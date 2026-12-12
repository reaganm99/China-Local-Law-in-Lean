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

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文
第十一条　施工图审查机构不得有下列行为：
（一）超出范围从事施工图审查；
（二）使用不符合条件的人员进行施工图审查；
（三）未按规定的内容进行施工图审查；
（四）未按规定上报审查发现的违法违规行为；
（五）未按规定填写审查意见告知书；
（六）未按规定在审查合格书和施工图上签字盖章；
（七）已出具审查合格书的施工图，仍有违反法律、法规和工程建设强制性标准的；
（八）出具虚假施工图审查合格书；
（九）审查与本机构存在隶属关系或者其他利害关系的建设单位送审或者勘察、设计单位编制的施工图文件；
（十）法律、法规禁止的其他行为。
禁止行为 · 「施工图审查机构不得有下列行为：」
-/
def check_87475d177329_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_87475d177329_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_87475d177329_11 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_87475d177329_11, and_assoc]
example : (check_87475d177329_11 false false false false false false false false false false, check_87475d177329_11 false false false false false false false false false true, check_87475d177329_11 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文
第三十一条　违反本条例规定，建设工程勘察、设计单位有下列情形之一的，按照下列规定予以处罚：
（一）违反本条例第六条规定，由资质许可机关责令限期办理；逾期不办理的，可处一千元以上一万元以下罚款；
（二）违反本条例第八条第一项、第二项、第三项规定的，责令停止违法行为，处合同约定的勘察费、设计费一倍以上二倍以下罚款，有违法所得的，予以没收；可以责令停业整顿，降低资质等级；情节严重的，吊销资质证书；未取得资质证书承揽工程的，予以取缔，处合同约定的勘察费、设计费一倍以上二倍以下罚款，有违法所得的，予以没收；以欺骗手段取得资质证书承揽工程的，吊销资质证书，处合同约定的勘察费、设计费一倍以上二倍以下罚款，有违法所得的，予以没收；
（三）违反本条例第八条第四项规定的，给予警告，责令改正，并处一万元以上三万元以下罚款；造成损失的，依法承担赔偿责任；
（四）违反本条例第十四条规定，未按照规定提供企业信用档案信息的，给予警告，责令限期改正；逾期未改正的，可处一千元以上一万元以下罚款。
任一情形 · 「违反本条例规定，建设工程勘察、设计单位有下列情形之一的，按照下列规定予以处罚：」
-/
def check_87475d177329_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_87475d177329_31 (x1 x2 x3 x4 : Bool) :
    check_87475d177329_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_87475d177329_31, and_assoc]
example : (check_87475d177329_31 false false false false, check_87475d177329_31 false false false true, check_87475d177329_31 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文
第三十二条　违反本条例规定，勘察、设计单位未依据项目批准文件，城乡规划及专业规划，国家规定的建设工程勘察、设计深度要求编制建设工程勘察、设计文件的，责令限期改正;逾期不改正的，处十万元以上三十万元以下罚款;造成工程质量事故或者环境污染和生态破坏的，责令停业整顿，降低资质等级；情节严重的，吊销资质证书;造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_87475d177329_32 := inBand 10000000 30000000
theorem rule_87475d177329_32 (fen : Nat) :
    check_87475d177329_32 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_87475d177329_32 9999999, check_87475d177329_32 10000000, check_87475d177329_32 30000000, check_87475d177329_32 30000001) =
    (false, true, true, false) := by decide

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文
第三十三条　违反本条例规定，有下列行为之一的，责令改正，处十万元以上三十万元以下罚款:
（一）勘察单位未按照工程建设强制性标准进行勘察的;
（二）设计单位未根据勘察成果文件进行工程设计的;
（三）设计单位指定建筑材料、建筑构配件的生产厂、供应商的；
（四）设计单位未按照工程建设强制性标准进行设计的。
有前款所列行为，造成工程质量事故的，责令停业整顿，降低资质等级;情节严重的，吊销资质证书;造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_87475d177329_33 := inBand 10000000 30000000
theorem rule_87475d177329_33 (fen : Nat) :
    check_87475d177329_33 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_87475d177329_33 9999999, check_87475d177329_33 10000000, check_87475d177329_33 30000000, check_87475d177329_33 30000001) =
    (false, true, true, false) := by decide

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文
第三十四条　违反本条例规定，施工图审查机构有下列情形之一的，按照下列规定予以处罚：
（一）违反本条例第十一条第一项至第七项规定的，责令改正，处三万元罚款，并记入信用档案；情节严重的，不再将其列入审查机构名录；
（二）违反本条例第十一条第八项规定的，审查合格书无效，处三万元罚款，不再将其列入审查机构名录；
（三）违反本条例第十一条第九项规定的，责令改正，并处三万元罚款；情节严重的，不再将其列入审查机构名录。
任一情形 · 「违反本条例规定，施工图审查机构有下列情形之一的，按照下列规定予以处罚：」
-/
def check_87475d177329_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_87475d177329_34 (x1 x2 x3 : Bool) :
    check_87475d177329_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_87475d177329_34, and_assoc]
example : (check_87475d177329_34 false false false, check_87475d177329_34 false false true, check_87475d177329_34 true false false) =
    (false, true, true) := by decide

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文
第三十五条　违反本条例规定，建设工程勘察、设计注册执业人员和其他专业技术人员有下列情形之一的，按照下列规定予以处罚：
（一）违反本条例第十二条第二款规定的，责令停止违法行为，没收违法所得，处违法所得二倍以上五倍以下罚款；给他人造成损失的，依法承担赔偿责任；
（二）违反本条例第十三条第一款规定的，责令停止违法行为，没收违法所得，处违法所得二倍以上五倍以下罚款；情节严重的，可以责令停止执行业务或者吊销资格证书；给他人造成损失的，依法承担赔偿责任；
（三）违反本条例第十三条第二款规定的，责令停止违法行为，没收违法所得，并处一万元以上三万元以下罚款；情节严重的，责令停止执业一至三年；造成工程质量事故的，吊销资格证书。
任一情形 · 「违反本条例规定，建设工程勘察、设计注册执业人员和其他专业技术人员有下列情形之一的，按照下列规定予以处罚：」
-/
def check_87475d177329_35 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_87475d177329_35 (x1 x2 x3 : Bool) :
    check_87475d177329_35 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_87475d177329_35, and_assoc]
example : (check_87475d177329_35 false false false, check_87475d177329_35 false false true, check_87475d177329_35 true false false) =
    (false, true, true) := by decide

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文
第四十一条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_87475d177329_41 := reached 20191001
theorem rule_87475d177329_41 (d : Nat) (h : check_87475d177329_41 d) (later : Nat) (le : d ≤ later) :
    check_87475d177329_41 later := reached_later h le
example : ¬ check_87475d177329_41 20190930 ∧ check_87475d177329_41 20191001 := by
  unfold check_87475d177329_41 reached
  decide

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文
第十五条　建设单位应当自收到施工单位工程竣工报告之日起二十日内，对符合竣工验收条件的工程按照规定程序组织工程竣工验收，并提前七个工作日将验收时间、地点、验收组名单等信息书面通知负责监督该工程的住房和城乡建设主管部门或者建设工程质量安全监督机构。
住宅工程应当在工程竣工验收前先组织分户验收。
单位工程竣工验收合格，且具备法律、法规规定的其他条件后，方可交付使用。
建设工程竣工验收合格后，建设单位应当将工程竣工验收报告、工程质量保修书等法律法规规定的文件报工程所在地住房和城乡建设主管部门办理竣工备案，并及时向相关的档案管理部门移交建设、勘察、设计、施工、监理等责任主体项目负责人终身责任信息档案及其他建设项目档案。
建设单位应当在建设工程竣工验收合格之日起十五日内按照要求设置永久性标牌。
交通、水利、消防、环保、人民防空、通信等专业工程的竣工验收备案，按照相关规定执行。
日数余量 · 「自收到施工单位工程竣工报告之日起二十日内」
-/
def check_40eb5e28222a_15 := remaining .day 20
theorem rule_40eb5e28222a_15 (used : Nat) :
    (∃ r : Int, check_40eb5e28222a_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_40eb5e28222a_15 .day 19, check_40eb5e28222a_15 .day 20, check_40eb5e28222a_15 .day 21, check_40eb5e28222a_15 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文
第四十八条　违反本条例规定，建设单位委托未取得相应资质的检测机构进行检测的，由住房和城乡建设主管部门或者建设工程质量安全监督机构责令改正，并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_40eb5e28222a_48 := inBand 1000000 3000000
theorem rule_40eb5e28222a_48 (fen : Nat) :
    check_40eb5e28222a_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_40eb5e28222a_48 999999, check_40eb5e28222a_48 1000000, check_40eb5e28222a_48 3000000, check_40eb5e28222a_48 3000001) =
    (false, true, true, false) := by decide

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文
第五十条　违反本条例规定，施工单位不履行保修义务或者拖延履行保修义务的，由住房和城乡建设主管部门或者建设工程质量安全监督机构责令改正，处十万元以上二十万元以下罚款，并对在保修期内因质量缺陷造成的损失承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_40eb5e28222a_50 := inBand 10000000 20000000
theorem rule_40eb5e28222a_50 (fen : Nat) :
    check_40eb5e28222a_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_40eb5e28222a_50 9999999, check_40eb5e28222a_50 10000000, check_40eb5e28222a_50 20000000, check_40eb5e28222a_50 20000001) =
    (false, true, true, false) := by decide

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文
第五十三条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_40eb5e28222a_53 := reached 20211001
theorem rule_40eb5e28222a_53 (d : Nat) (h : check_40eb5e28222a_53 d) (later : Nat) (le : d ≤ later) :
    check_40eb5e28222a_53 later := reached_later h le
example : ¬ check_40eb5e28222a_53 20210930 ∧ check_40eb5e28222a_53 20211001 := by
  unfold check_40eb5e28222a_53 reached
  decide

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文
第二十七条　工程造价咨询企业不得有下列行为：
（一）同时接受招标人和投标人或者两个以上投标人对同一工程项目的工程造价咨询业务；
（二）以给予回扣、恶意压低收费等方式进行不正当竞争；
（三）转包承接的工程造价咨询业务；
（四）法律、行政法规禁止的其他行为。
禁止行为 · 「工程造价咨询企业不得有下列行为：」
-/
def check_e2086a87a87f_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e2086a87a87f_27 (x1 x2 x3 x4 : Bool) :
    check_e2086a87a87f_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e2086a87a87f_27, and_assoc]
example : (check_e2086a87a87f_27 false false false false, check_e2086a87a87f_27 false false false true, check_e2086a87a87f_27 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文
第二十八条　注册造价工程师不得有下列行为：
（一）不履行注册造价工程师义务；
（二）在执业过程中，索贿、受贿或者谋取合同约定费用外的其他利益；
（三）在执业过程中实施商业贿赂；
（四）签署有虚假记载、误导性陈述的工程造价成果文件；
（五）以个人名义承接工程造价业务；
（六）允许他人以自己名义从事工程造价业务；
（七）同时在两个或者两个以上单位执业；
（八）涂改、倒卖、出租、出借或者以其他形式非法转让注册证书或者执业印章；
（九）超出执业范围、注册专业范围执业；
（十）法律、行政法规禁止的其他行为。
禁止行为 · 「注册造价工程师不得有下列行为：」
-/
def check_e2086a87a87f_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_e2086a87a87f_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_e2086a87a87f_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_e2086a87a87f_28, and_assoc]
example : (check_e2086a87a87f_28 false false false false false false false false false false, check_e2086a87a87f_28 false false false false false false false false false true, check_e2086a87a87f_28 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文
第三十六条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_e2086a87a87f_36 := reached 20230901
theorem rule_e2086a87a87f_36 (d : Nat) (h : check_e2086a87a87f_36 d) (later : Nat) (le : d ≤ later) :
    check_e2086a87a87f_36 later := reached_later h le
example : ¬ check_e2086a87a87f_36 20230831 ∧ check_e2086a87a87f_36 20230901 := by
  unfold check_e2086a87a87f_36 reached
  decide

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文
第十二条　执法人员与当事人有直接利害关系的，应当回避。
当事人认为执法人员有前款情形的，可以向执法机构申请其回避。执法机构应当在三日内作出是否回避的决定，并答复当事人。
日数余量 · 「三日内」
-/
def check_92de523f6f46_12 := remaining .day 3
theorem rule_92de523f6f46_12 (used : Nat) :
    (∃ r : Int, check_92de523f6f46_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_92de523f6f46_12 .day 2, check_92de523f6f46_12 .day 3, check_92de523f6f46_12 .day 4, check_92de523f6f46_12 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文
第十四条　执法人员履行职责，不得有下列行为：
(一)妨碍当事人的正常生产经营活动；
(二)侵犯当事人的合法权益；
(三)收受贿赂或者谋取不正当利益；
(四)参与当事人安排有碍公正执法的活动；
(五)泄露当事人的商业秘密或者其他不宜公开的信息；
(六)泄露举报人的相关信息；
(七)其他违法违规行为。
禁止行为 · 「执法人员履行职责，不得有下列行为：」
-/
def check_92de523f6f46_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_92de523f6f46_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_92de523f6f46_14 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_92de523f6f46_14, and_assoc]
example : (check_92de523f6f46_14 false false false false false false false, check_92de523f6f46_14 false false false false false false true, check_92de523f6f46_14 true false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文
第二十七条　本条例自2020年8月1日起施行。
施行日 · 「本条例自2020年8月1日起施行。」
-/
def check_92de523f6f46_27 := reached 20200801
theorem rule_92de523f6f46_27 (d : Nat) (h : check_92de523f6f46_27 d) (later : Nat) (le : d ≤ later) :
    check_92de523f6f46_27 later := reached_later h le
example : ¬ check_92de523f6f46_27 20200731 ∧ check_92de523f6f46_27 20200801 := by
  unfold check_92de523f6f46_27 reached
  decide

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文
第三十七条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_a2f21c192f35_37 := reached 20260101
theorem rule_a2f21c192f35_37 (d : Nat) (h : check_a2f21c192f35_37 d) (later : Nat) (le : d ≤ later) :
    check_a2f21c192f35_37 later := reached_later h le
example : ¬ check_a2f21c192f35_37 20251231 ∧ check_a2f21c192f35_37 20260101 := by
  unfold check_a2f21c192f35_37 reached
  decide

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文
第二十六条　应征公民拒绝、逃避征集服现役的，由县级人民政府责令限期改正；逾期不改正的，由县级人民政府强制其履行服现役义务，并处一万元以上三万元以下罚款。
有前款行为拒不改正的，依法不得录用为公务员或者参照《中华人民共和国公务员法》管理的工作人员，不得招录、聘用为国有企业和事业单位工作人员，两年内不准出境或者升学复学，并纳入履行国防义务严重失信主体名单实施联合惩戒。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_f9888a05829f_26 := inBand 1000000 3000000
theorem rule_f9888a05829f_26 (fen : Nat) :
    check_f9888a05829f_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f9888a05829f_26 999999, check_f9888a05829f_26 1000000, check_f9888a05829f_26 3000000, check_f9888a05829f_26 3000001) =
    (false, true, true, false) := by decide

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文
第二十八条　机关、团体、企业事业组织拒绝完成征兵任务的，阻挠公民履行兵役义务的，或者有其他妨害征兵工作行为的，由县级以上人民政府责令改正，并可以处二万元以上五万元以下罚款；对单位负有责任的领导人员、直接负责的主管人员和其他直接责任人员，给予警告或者通报批评，并可以处二千元以上一万元以下罚款。
明知是逃离部队的新兵而招录、聘用的，由县级人民政府责令改正，并处二万元以上五万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_f9888a05829f_28 := inBand 200000 1000000
theorem rule_f9888a05829f_28 (fen : Nat) :
    check_f9888a05829f_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_f9888a05829f_28 199999, check_f9888a05829f_28 200000, check_f9888a05829f_28 1000000, check_f9888a05829f_28 1000001) =
    (false, true, true, false) := by decide

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文
第三十一条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_f9888a05829f_31 := reached 20261101
theorem rule_f9888a05829f_31 (d : Nat) (h : check_f9888a05829f_31 d) (later : Nat) (le : d ≤ later) :
    check_f9888a05829f_31 later := reached_later h le
example : ¬ check_f9888a05829f_31 20261031 ∧ check_f9888a05829f_31 20261101 := by
  unfold check_f9888a05829f_31 reached
  decide

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文
第六十条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_4a43c0af6082_60 := reached 20221101
theorem rule_4a43c0af6082_60 (d : Nat) (h : check_4a43c0af6082_60 d) (later : Nat) (le : d ≤ later) :
    check_4a43c0af6082_60 later := reached_later h le
example : ¬ check_4a43c0af6082_60 20221031 ∧ check_4a43c0af6082_60 20221101 := by
  unfold check_4a43c0af6082_60 reached
  decide

/- 《甘肃省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657
原文
第十二条　在技术交易活动中，禁止下列行为：
（一）侵犯他人知识产权及其他技术权益；
（二）窃取他人技术秘密；
（三）以欺诈、胁迫、贿赂等手段订立技术合同；
（四）非法垄断技术和阻碍技术成果转化应用；
（五）向他人提供危害国家安全、损害社会公共利益以及违反伦理道德的技术；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在技术交易活动中，禁止下列行为：」
-/
def check_ee87960ac23f_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ee87960ac23f_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ee87960ac23f_12 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ee87960ac23f_12, and_assoc]
example : (check_ee87960ac23f_12 false false false false false false, check_ee87960ac23f_12 false false false false false true, check_ee87960ac23f_12 true false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657
原文
第二十三条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_ee87960ac23f_23 := reached 20220101
theorem rule_ee87960ac23f_23 (d : Nat) (h : check_ee87960ac23f_23 d) (later : Nat) (le : d ≤ later) :
    check_ee87960ac23f_23 later := reached_later h le
example : ¬ check_ee87960ac23f_23 20211231 ∧ check_ee87960ac23f_23 20220101 := by
  unfold check_ee87960ac23f_23 reached
  decide

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文
第九条　按照国家有关规定，必须招标的项目需要履行项目审批、核准手续的，其招标范围、方式、组织形式应当报项目审批、核准部门审批、核准。
项目审批、核准部门应当自审批、核准之日起7日内，将审批、核准确定的招标范围、方式、组织形式通报有关行政部门，有关行政部门应当在其门户网站上依法向社会公开。
招标人应当按照审批、核准的招标范围、方式、组织形式组织招标。确需修改的，应当向原审批、核准部门重新办理有关审批、核准手续。
日数余量 · 「自审批、核准之日起7日内」
-/
def check_bbe0c75b8c95_9 := remaining .day 7
theorem rule_bbe0c75b8c95_9 (used : Nat) :
    (∃ r : Int, check_bbe0c75b8c95_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_bbe0c75b8c95_9 .day 6, check_bbe0c75b8c95_9 .day 7, check_bbe0c75b8c95_9 .day 8, check_bbe0c75b8c95_9 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文
第十一条　依法必须招标的项目进行招标，应当具备下列条件：
（一）招标人已经依法成立；
（二）招标项目、招标范围、方式和组织形式应当履行审批、核准手续的，已经审批、核准；
（三）有相应资金或者资金来源已经落实；
（四）有完备的招标所需的技术资料等文件；
（五）法律、法规规定的其他条件。
全部条件 · 「依法必须招标的项目进行招标，应当具备下列条件：」
-/
def check_bbe0c75b8c95_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_bbe0c75b8c95_11 (x1 x2 x3 x4 x5 : Bool) :
    check_bbe0c75b8c95_11 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_bbe0c75b8c95_11, and_assoc]
example : (check_bbe0c75b8c95_11 true true true true true, check_bbe0c75b8c95_11 true true true true false, check_bbe0c75b8c95_11 false true true true true) =
    (true, false, false) := by decide

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文
第二十九条　依法必须进行招标的项目，招标人应当在中标通知书发出之日起30日内，按照招标文件和中标人的投标文件订立书面合同。合同不得有违反招标文件、投标文件实质性内容的规定，合同价应当与中标价一致。
日数余量 · 「30日内」
-/
def check_bbe0c75b8c95_29 := remaining .day 30
theorem rule_bbe0c75b8c95_29 (used : Nat) :
    (∃ r : Int, check_bbe0c75b8c95_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bbe0c75b8c95_29 .day 29, check_bbe0c75b8c95_29 .day 30, check_bbe0c75b8c95_29 .day 31, check_bbe0c75b8c95_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文
第三十一条　招标人应当自确定中标人之日起15日内，向有关行政部门提交招标投标情况的书面报告和电子文档。书面报告和电子文档应当包含以下主要内容：
（一）招标文件主要内容响应情况；
（二）招标方式和组织形式等基本情况；
（三）投标人的资格审查情况；
（四）评标委员会的组成情况；
（五）评标报告；
（六）中标结果；
（七）法律、法规规定的其他内容。
日数余量 · 「自确定中标人之日起15日内」
-/
def check_bbe0c75b8c95_31 := remaining .day 15
theorem rule_bbe0c75b8c95_31 (used : Nat) :
    (∃ r : Int, check_bbe0c75b8c95_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_bbe0c75b8c95_31 .day 14, check_bbe0c75b8c95_31 .day 15, check_bbe0c75b8c95_31 .day 16, check_bbe0c75b8c95_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文
第三十四条　招标人违反本条例规定，以不合理的条件限制、排斥潜在投标人或者投标人的，由有关行政部门依法责令改正，可以处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_bbe0c75b8c95_34 := inBand 1000000 5000000
theorem rule_bbe0c75b8c95_34 (fen : Nat) :
    check_bbe0c75b8c95_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bbe0c75b8c95_34 999999, check_bbe0c75b8c95_34 1000000, check_bbe0c75b8c95_34 5000000, check_bbe0c75b8c95_34 5000001) =
    (false, true, true, false) := by decide

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文
第三十五条　违反本条例规定，影响公平竞争的，由有关行政部门给予警告，可以并处一万元以上十万元以下罚款，影响中标结果的，中标无效；对单位直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_bbe0c75b8c95_35 := inBand 1000000 10000000
theorem rule_bbe0c75b8c95_35 (fen : Nat) :
    check_bbe0c75b8c95_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_bbe0c75b8c95_35 999999, check_bbe0c75b8c95_35 1000000, check_bbe0c75b8c95_35 10000000, check_bbe0c75b8c95_35 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文
第二十八条　省人民政府数据主管部门应当会同有关部门建立数据交易管理制度，引导规范数据交易行为，建立资产评估、登记结算、交易撮合、争议解决等数据要素市场运营体系。
企业等经营主体应当加强数据质量管理，确保交易数据的合法性、真实性、准确性、完整性和时效性。
数据交易活动应当遵循自愿、平等、公平和诚实守信原则，有下列情形之一的，不得交易：
（一）危害国家安全、社会公共利益的；
（二）侵害他人合法权益、个人隐私的；
（三）未经合法权利人授权同意的；
（四）法律、法规禁止交易的其他情形。
任一情形 · 「数据交易活动应当遵循自愿、平等、公平和诚实守信原则，有下列情形之一的，不得交易：」
-/
def check_178da1c14f8d_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_178da1c14f8d_28 (x1 x2 x3 x4 : Bool) :
    check_178da1c14f8d_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_178da1c14f8d_28, and_assoc]
example : (check_178da1c14f8d_28 false false false false, check_178da1c14f8d_28 false false false true, check_178da1c14f8d_28 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文
第六十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_178da1c14f8d_63 := reached 20260101
theorem rule_178da1c14f8d_63 (d : Nat) (h : check_178da1c14f8d_63 d) (later : Nat) (le : d ≤ later) :
    check_178da1c14f8d_63 later := reached_later h le
example : ¬ check_178da1c14f8d_63 20251231 ∧ check_178da1c14f8d_63 20260101 := by
  unfold check_178da1c14f8d_63 reached
  decide

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文
第四十七条　违反本条例第十一条第一项、第二项规定，随地吐痰、便溺，破坏公厕卫生，随地乱扔果皮、纸屑、塑料袋、口香糖、烟头等废弃物的，由相应行政主管部门除责令其纠正违法行为、采取补救措施外，可以并处警告、五十元以上二百元以下罚款。
违反本条例第十一条第四项规定，在建筑物、构筑物、地面等公共设施上涂写、刻画、喷涂、粘贴的，由相应行政主管部门除责令其纠正违法行为、采取补救措施外，可以并处警告、五十元以上五百元以下罚款。
违反本条例第十一条第五项规定，在当地人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由县级以上人民政府确定的监督管理部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
违反本条例第十一条第一项规定，破坏公厕设施的；违反第三项规定，不按规定分类投放垃圾的；违反第五项规定，损坏公共环境卫生设施、花草树木的；违反第六项规定，燃放烟花爆竹的；违反第七项规定，不遵守饲养畜禽有关规定的，由相应行政主管部门依照有关法律法规予以处罚。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_7b990d1ddba2_47 := inBand 5000 20000
theorem rule_7b990d1ddba2_47 (fen : Nat) :
    check_7b990d1ddba2_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7b990d1ddba2_47 4999, check_7b990d1ddba2_47 5000, check_7b990d1ddba2_47 20000, check_7b990d1ddba2_47 20001) =
    (false, true, true, false) := by decide

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文
第四十八条　违反本条例第二十条规定，携带犬只外出进入禁犬区域，未按规定使用束犬链，未及时清理犬只粪便的，由相应行政主管部门责令改正，拒不改正的，处五十元以上二百元以下罚款。不听劝阻，携带宠物强行进入宾馆、饭店等公共场所，处一百元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_7b990d1ddba2_48 := inBand 5000 20000
theorem rule_7b990d1ddba2_48 (fen : Nat) :
    check_7b990d1ddba2_48 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7b990d1ddba2_48 4999, check_7b990d1ddba2_48 5000, check_7b990d1ddba2_48 20000, check_7b990d1ddba2_48 20001) =
    (false, true, true, false) := by decide

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文
第三十七条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_a7cee6142817_37 := reached 20261101
theorem rule_a7cee6142817_37 (d : Nat) (h : check_a7cee6142817_37 d) (later : Nat) (le : d ≤ later) :
    check_a7cee6142817_37 later := reached_later h le
example : ¬ check_a7cee6142817_37 20261031 ∧ check_a7cee6142817_37 20261101 := by
  unfold check_a7cee6142817_37 reached
  decide

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文
第六十六条　违反本条例第三十八条规定，未经许可通过网络经营旅行社业务的，由旅游主管部门责令改正，没收违法所得，并处一万元以上十万元以下罚款;违法所得十万元以上的，并处违法所得一倍以上五倍以下罚款;对有关责任人员，处二千元以上二万元以下罚款。
未在网站主页的显著位置标明其业务经营许可证信息的，由旅游主管部门责令改正；拒不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_00a1e21648f1_66 := inBand 1000000 10000000
theorem rule_00a1e21648f1_66 (fen : Nat) :
    check_00a1e21648f1_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_00a1e21648f1_66 999999, check_00a1e21648f1_66 1000000, check_00a1e21648f1_66 10000000, check_00a1e21648f1_66 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文
第六十八条　违反本条例第六十一条规定，被评定等级的景区（点）、旅游饭店等旅游经营者，经检查不符合相应等级标准的，由旅游主管部门责令限期整改；经整改仍不符合标准的，降低或者取消其已经获得的质量等级。
未被评定等级的景区（点）、旅游饭店等旅游经营者使用或者变相使用等级称谓从事经营活动的，由旅游主管部门责令改正，并处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_00a1e21648f1_68 := inBand 500000 5000000
theorem rule_00a1e21648f1_68 (fen : Nat) :
    check_00a1e21648f1_68 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_00a1e21648f1_68 499999, check_00a1e21648f1_68 500000, check_00a1e21648f1_68 5000000, check_00a1e21648f1_68 5000001) =
    (false, true, true, false) := by decide

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文
第七十一条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_00a1e21648f1_71 := reached 20211001
theorem rule_00a1e21648f1_71 (d : Nat) (h : check_00a1e21648f1_71 d) (later : Nat) (le : d ≤ later) :
    check_00a1e21648f1_71 later := reached_later h le
example : ¬ check_00a1e21648f1_71 20210930 ∧ check_00a1e21648f1_71 20211001 := by
  unfold check_00a1e21648f1_71 reached
  decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第十八条　村民选举委员会应当在选举日的二十日前，公布登记参加选举的村民名单。
对登记参加选举的村民名单有异议的，应当自名单公布之日起五日内向村民选举委员会申诉，村民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
登记参加选举的村民名单出现变动后，村民选举委员会应当及时公布。
日数余量 · 「自名单公布之日起五日内」
-/
def check_6171613955d9_18 := remaining .day 5
theorem rule_6171613955d9_18 (used : Nat) :
    (∃ r : Int, check_6171613955d9_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_6171613955d9_18 .day 4, check_6171613955d9_18 .day 5, check_6171613955d9_18 .day 6, check_6171613955d9_18 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第二十一条　村民选举委员会在县（市、区）、乡镇换届选举指导机构指导帮助下，对候选人资格进行审查后，于选举日的五日前在村民委员会和各村民小组所在地以得票多少为序公布候选人名单，并报乡镇换届选举指导机构备案。
候选人不愿意接受提名的，应当自名单公布之日起二日内向村民选举委员会书面提出，村民选举委员会应当及时确认并公告。
候选人缺额时，应当按照提名得票多少的顺序依次递补，并经过资格审查后公告；递补名额不足的，应当就不足名额另行提名并公告。
候选人一经确定，非经法定程序，任何组织或者个人不得擅自调整或者变更。
日数余量 · 「自名单公布之日起二日内」
-/
def check_6171613955d9_21 := remaining .day 2
theorem rule_6171613955d9_21 (used : Nat) :
    (∃ r : Int, check_6171613955d9_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_6171613955d9_21 .day 1, check_6171613955d9_21 .day 2, check_6171613955d9_21 .day 3, check_6171613955d9_21 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第二十九条　村民委员会成员候选人或者其他登记参加选举的村民，获得参加投票的村民过半数的选票，始得当选。主任、副主任的当选人按照得票多少的顺序确定。主任、副主任的当选人中有妇女的，委员的当选人按照得票多少的顺序确定；没有妇女的，委员的当选人按照下列原则确定：
（一）有妇女获得过半数选票的，应当首先确定得票最多的妇女当选，其他当选人按照得票多少的顺序确定；
（二）没有妇女获得过半数选票的，应当在委员的应选名额中确定一个名额另行选举妇女成员，其他当选人按照得票多少的顺序确定。
得票数相等不能确定当选人的，应当当场对得票数相等的人员再次投票，以得票多的当选。
当选人数不足应选名额的，不足的名额应当在十日内另行选举。
日数余量 · 「十日内」
-/
def check_6171613955d9_29 := remaining .day 10
theorem rule_6171613955d9_29 (used : Nat) :
    (∃ r : Int, check_6171613955d9_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6171613955d9_29 .day 9, check_6171613955d9_29 .day 10, check_6171613955d9_29 .day 11, check_6171613955d9_29 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第三十三条　村民对选举程序或者选举结果有异议的，应当在选举结果公布后六十日内向乡镇人民政府、县（市、区）人民政府及其有关主管部门或者县（市、区）基层群众自治指导监督部门提出书面意见。受理的部门和单位应当自受理之日起三十日内依法认定并作出书面答复。
日数余量 · 「六十日内」
-/
def check_6171613955d9_33 := remaining .day 60
theorem rule_6171613955d9_33 (used : Nat) :
    (∃ r : Int, check_6171613955d9_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_6171613955d9_33 .day 59, check_6171613955d9_33 .day 60, check_6171613955d9_33 .day 61, check_6171613955d9_33 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第三十四条　有下列情形之一的，选举无效：
（一）村民选举委员会未按照法定程序产生的；
（二）候选人的产生不符合法律、法规规定的；
（三）参加投票的选民人数未达到法定人数的；
（四）违反法定差额选举原则的；
（五）收回选票多于发出选票的；
（六）没有公开唱票、计票的；
（七）没有当场公布选举结果的；
（八）其他违反法律、法规有关选举程序规定的。
任一情形 · 「有下列情形之一的，选举无效：」
-/
def check_6171613955d9_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_6171613955d9_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_6171613955d9_34 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_6171613955d9_34, and_assoc]
example : (check_6171613955d9_34 false false false false false false false false, check_6171613955d9_34 false false false false false false false true, check_6171613955d9_34 true false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第三十五条　因村民选举委员会未按照法定程序产生而造成选举无效的，乡镇换届选举指导机构应当指导重新选举。因其他原因认定选举无效的，由村民选举委员会组织重新选举，时间由村民代表会议确定。
重新选举应当在三十日内进行。
日数余量 · 「三十日内」
-/
def check_6171613955d9_35 := remaining .day 30
theorem rule_6171613955d9_35 (used : Nat) :
    (∃ r : Int, check_6171613955d9_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6171613955d9_35 .day 29, check_6171613955d9_35 .day 30, check_6171613955d9_35 .day 31, check_6171613955d9_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第三十六条　新一届村民委员会产生后，上一届村民委员会应当在十日内将印章、办公场所、办公用具、集体财务账册、固定资产、债权债务、工作档案以及其他相关资料和资产，一并移交给新一届村民委员会。
工作移交由村民选举委员会主持，乡镇人民政府应当派员监督。
日数余量 · 「十日内」
-/
def check_6171613955d9_36 := remaining .day 10
theorem rule_6171613955d9_36 (used : Nat) :
    (∃ r : Int, check_6171613955d9_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6171613955d9_36 .day 9, check_6171613955d9_36 .day 10, check_6171613955d9_36 .day 11, check_6171613955d9_36 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第三十八条　村民委员会成员有下列情形之一的，乡镇人民政府可以提出罢免建议：
（一）违反法律、法规或者政策，不适合继续担任村民委员会成员的；
（二）失职、渎职造成重大损失或者严重后果的；
（三）未经村民委员会同意，连续三十日以上无正当理由不参加村民委员会工作的。
任一情形 · 「村民委员会成员有下列情形之一的，乡镇人民政府可以提出罢免建议：」
-/
def check_6171613955d9_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6171613955d9_38 (x1 x2 x3 : Bool) :
    check_6171613955d9_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6171613955d9_38, and_assoc]
example : (check_6171613955d9_38 false false false, check_6171613955d9_38 false false true, check_6171613955d9_38 true false false) =
    (false, true, true) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第三十九条　村民委员会应当在接到罢免要求或者罢免建议之日起三十日内召开村民会议进行无记名投票。
村民委员会组织投票时，提出罢免要求的村民或者村民代表，以及提出罢免建议的乡镇人民政府，应当推选代表或者指派人员到会作出说明并回答有关询问，被提出罢免的村民委员会成员有权出席会议并提出申辩意见。
罢免村民委员会成员，应当有登记参加选举的村民过半数投票，并经投票的村民过半数通过。罢免结果应当予以公告。罢免未获通过的，一年内不得以同一理由再次提出罢免要求或者罢免建议。
罢免村民委员会主任或者全体村民委员会成员，应当在县（市、区）基层群众自治指导监督部门和乡镇人民政府的指导下，由重新推选产生的村民选举委员会主持。
日数余量 · 「三十日内」
-/
def check_6171613955d9_39 := remaining .day 30
theorem rule_6171613955d9_39 (used : Nat) :
    (∃ r : Int, check_6171613955d9_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6171613955d9_39 .day 29, check_6171613955d9_39 .day 30, check_6171613955d9_39 .day 31, check_6171613955d9_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第四十条　村民委员会成员有下列情形之一的，其职务自行终止：
（一）被判处刑罚的；
（二）村民会议或者村民代表会议民主评议连续两次不称职的；
（三）丧失行为能力的；
（四）死亡或者被宣告失踪的；
（五）法律、法规规定的其他情形。
任一情形 · 「村民委员会成员有下列情形之一的，其职务自行终止：」
-/
def check_6171613955d9_40 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6171613955d9_40 (x1 x2 x3 x4 x5 : Bool) :
    check_6171613955d9_40 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6171613955d9_40, and_assoc]
example : (check_6171613955d9_40 false false false false false, check_6171613955d9_40 false false false false true, check_6171613955d9_40 true false false false false) =
    (false, true, true) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第四十二条　村民委员会成员出缺，且本届村民委员会任期尚有一年以上的可以补选，主任、副主任由村民会议补选，委员由村民会议或者村民代表会议补选。
村民委员会成员不足三人时，应当在三十日内进行补选；已足三人但仍缺额的，是否补选，由村民委员会提出意见，经村民会议或者村民代表会议讨论决定。补选村民委员会个别成员的，由村民委员会主持；补选全体村民委员会成员的，由重新推选产生的村民选举委员会主持。补选程序参照村民委员会选举程序。
补选的村民委员会成员的任期至本届村民委员会任期届满时止。
日数余量 · 「三十日内」
-/
def check_6171613955d9_42 := remaining .day 30
theorem rule_6171613955d9_42 (used : Nat) :
    (∃ r : Int, check_6171613955d9_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6171613955d9_42 .day 29, check_6171613955d9_42 .day 30, check_6171613955d9_42 .day 31, check_6171613955d9_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第四十三条　罢免、补选村民委员会成员或者村民委员会成员职务终止、辞职，村民委员会应当及时向全体村民公告，并在五日内报乡镇人民政府和县（市、区）基层群众自治指导监督部门备案。
日数余量 · 「五日内」
-/
def check_6171613955d9_43 := remaining .day 5
theorem rule_6171613955d9_43 (used : Nat) :
    (∃ r : Int, check_6171613955d9_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_6171613955d9_43 .day 4, check_6171613955d9_43 .day 5, check_6171613955d9_43 .day 6, check_6171613955d9_43 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第四十四条　违反本办法规定，有下列行为之一的，由县（市、区）人民政府或者乡镇人民政府责令改正：
（一）未经法定程序，调整、变更村民委员会成员候选人的；
（二）未经依法选举，指定、委派或者撤换村民委员会成员的；
（三）未经法定程序，罢免村民委员会成员的；
（四）无正当理由不组织或者拖延村民委员会换届选举的；
（五）以不正当手段妨碍村民委员会成员履行职责的。
任一情形 · 「违反本办法规定，有下列行为之一的，由县（市、区）人民政府或者乡镇人民政府责令改正：」
-/
def check_6171613955d9_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6171613955d9_44 (x1 x2 x3 x4 x5 : Bool) :
    check_6171613955d9_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6171613955d9_44, and_assoc]
example : (check_6171613955d9_44 false false false false false, check_6171613955d9_44 false false false false true, check_6171613955d9_44 true false false false false) =
    (false, true, true) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第四十九条　本办法自2026年1月1日起施行。
施行日 · 「本办法自2026年1月1日起施行。」
-/
def check_6171613955d9_49 := reached 20260101
theorem rule_6171613955d9_49 (d : Nat) (h : check_6171613955d9_49 d) (later : Nat) (le : d ≤ later) :
    check_6171613955d9_49 later := reached_later h le
example : ¬ check_6171613955d9_49 20251231 ∧ check_6171613955d9_49 20260101 := by
  unfold check_6171613955d9_49 reached
  decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文
第十六条　对发生严重林业有害生物面积在五十公顷以上的，林业有害生物防治检疫机构应当在七日内核实并报告所在地县（市、区）人民政府和省林业主管部门，并组织森林经营单位和个人进行除治。
日数余量 · 「七日内」
-/
def check_633c78c6f876_16 := remaining .day 7
theorem rule_633c78c6f876_16 (used : Nat) :
    (∃ r : Int, check_633c78c6f876_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_633c78c6f876_16 .day 6, check_633c78c6f876_16 .day 7, check_633c78c6f876_16 .day 8, check_633c78c6f876_16 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文
第三十八条　本条例自2018年9月1日起施行。
施行日 · 「本条例自2018年9月1日起施行。」
-/
def check_72699bfb0296_38 := reached 20180901
theorem rule_72699bfb0296_38 (d : Nat) (h : check_72699bfb0296_38 d) (later : Nat) (le : d ≤ later) :
    check_72699bfb0296_38 later := reached_later h le
example : ¬ check_72699bfb0296_38 20180831 ∧ check_72699bfb0296_38 20180901 := by
  unfold check_72699bfb0296_38 reached
  decide

/- 《甘肃省查处生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12
原文
第十七条　属本条例第八条行为的，按照下列规定处罚；构成犯罪的，依法追究刑事责任：
（一）属第八条（一）项行为的，责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售商品货值金额百分之五十以上三倍以下罚款；有违法所得的，并处没收违法所得；情节严重的，依法吊销营业执照；
（二）属第八条（二）项行为的，责令停止销售，没收违法销售的产品，并处违法销售产品货值金额二倍以下的罚款；有违法所得的，并处没收违法所得；情节严重的，依法吊销营业执照；
（三）属第八条（三）项行为的，责令立即停止生产、销售，没收全部假冒伪劣商品，并处违法生产、销售商品货值金额等值以上三倍以下罚款；有违法所得的，并处没收违法所得；情节严重的，依法吊销营业执照；
（四）属第八条（四）项行为的，责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以下的罚款；有违法所得的，并处没收违法所得；情节严重的，依法吊销营业执照；
（五）属第八条（五）项行为的，责令改正，没收违法生产、销售的商品，并处违法生产、销售商品货值金额等值以下罚款；有违法所得的，并处没收违法所得；情节严重的，依法吊销营业执照；
（六）属第八条（六）项行为的，责令停止违法行为，没收违法生产、销售的商品。违法经营额五万元以上的，可以并处违法经营额五倍以下的罚款；没有违法经营额或者违法经营额不足五万元的，可以并处二十五万元以下的罚款；情节严重的，依法吊销营业执照；
（七）属第八条（七）项行为的，责令停止违法行为。未依法取得生产许可的，处一万元以上五万元以下罚款，有违法所得的，并处没收违法所得；假冒许可证编号的，没收违法生产、销售的商品，并处违法生产、销售商品货值金额等值以上三倍以下罚款，有违法所得的，并处没收违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_bcf33b333e4e_17 := inBand 1000000 5000000
theorem rule_bcf33b333e4e_17 (fen : Nat) :
    check_bcf33b333e4e_17 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bcf33b333e4e_17 999999, check_bcf33b333e4e_17 1000000, check_bcf33b333e4e_17 5000000, check_bcf33b333e4e_17 5000001) =
    (false, true, true, false) := by decide

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文
第四十五条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_b3cc62ac21d0_45 := reached 20220101
theorem rule_b3cc62ac21d0_45 (d : Nat) (h : check_b3cc62ac21d0_45 d) (later : Nat) (le : d ≤ later) :
    check_b3cc62ac21d0_45 later := reached_later h le
example : ¬ check_b3cc62ac21d0_45 20211231 ∧ check_b3cc62ac21d0_45 20220101 := by
  unfold check_b3cc62ac21d0_45 reached
  decide

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文
第四十九条　单位或者个人有下列行为之一的，由县级以上档案主管部门、有关机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）丢失属于国家所有的档案的；
（二）擅自提供、抄录、复制、公布属于国家所有的档案的；
（三）买卖或者非法转让属于国家所有的档案的；
（四）篡改、损毁、伪造档案或者擅自销毁档案的；
（五）将档案出卖、赠送给外国人或者外国组织的；
（六）不按规定归档或者不按期移交档案，被责令改正而拒不改正的；
（七）不按规定向社会开放、提供利用档案的；
（八）明知存在档案安全隐患而不采取补救措施，造成档案损毁、灭失，或者存在档案安全隐患被责令限期整改而逾期未整改的；
（九）发生档案安全事故后，不采取抢救措施或者隐瞒不报、拒绝调查的；
（十）档案工作人员玩忽职守，造成档案损毁、灭失的。
任一情形 · 「单位或者个人有下列行为之一的，由县级以上档案主管部门、有关机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_bc9a48e43f00_49 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_bc9a48e43f00_49 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_bc9a48e43f00_49 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_bc9a48e43f00_49, and_assoc]
example : (check_bc9a48e43f00_49 false false false false false false false false false false, check_bc9a48e43f00_49 false false false false false false false false false true, check_bc9a48e43f00_49 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文
第五十一条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_bc9a48e43f00_51 := reached 20221201
theorem rule_bc9a48e43f00_51 (d : Nat) (h : check_bc9a48e43f00_51 d) (later : Nat) (le : d ≤ later) :
    check_bc9a48e43f00_51 later := reached_later h le
example : ¬ check_bc9a48e43f00_51 20221130 ∧ check_bc9a48e43f00_51 20221201 := by
  unfold check_bc9a48e43f00_51 reached
  decide

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文
第四十七条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_f9605f80d088_47 := reached 20220801
theorem rule_f9605f80d088_47 (d : Nat) (h : check_f9605f80d088_47 d) (later : Nat) (le : d ≤ later) :
    check_f9605f80d088_47 later := reached_later h le
example : ¬ check_f9605f80d088_47 20220731 ∧ check_f9605f80d088_47 20220801 := by
  unfold check_f9605f80d088_47 reached
  decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文
第四十六条　机关、团体、企业事业单位违反本条例规定，有下列行为之一的，由县级以上人民政府责令改正，并可处一万元以上三万元以下罚款；对其主要负责人和直接责任人员可处一千元以上五千元以下罚款：
(一)应当建立民兵和预备役部队组织而拒绝建立的；
(二)应当设立基层人民武装部而拒绝设立或者擅自撤并的；
(三)拒绝完成民兵、预备役工作任务的；
(四)违规调整任用专职人民武装干部、预备役军官的；
(五)阻止民兵、预备役人员参加军事训练或者执行任务的；
(六)降低或者减少民兵、预备役人员参加军事训练或者执行任务期间应当享受的工资、福利待遇的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_42a50e4b00ba_46 := inBand 1000000 3000000
theorem rule_42a50e4b00ba_46 (fen : Nat) :
    check_42a50e4b00ba_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_42a50e4b00ba_46 999999, check_42a50e4b00ba_46 1000000, check_42a50e4b00ba_46 3000000, check_42a50e4b00ba_46 3000001) =
    (false, true, true, false) := by decide

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文
第四十三条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_b51748c5ba90_43 := reached 20251001
theorem rule_b51748c5ba90_43 (d : Nat) (h : check_b51748c5ba90_43 d) (later : Nat) (le : d ≤ later) :
    check_b51748c5ba90_43 later := reached_later h le
example : ¬ check_b51748c5ba90_43 20250930 ∧ check_b51748c5ba90_43 20251001 := by
  unfold check_b51748c5ba90_43 reached
  decide

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文
第三十七条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_5b1655f14cd9_37 := reached 20220801
theorem rule_5b1655f14cd9_37 (d : Nat) (h : check_5b1655f14cd9_37 d) (later : Nat) (le : d ≤ later) :
    check_5b1655f14cd9_37 later := reached_later h le
example : ¬ check_5b1655f14cd9_37 20220731 ∧ check_5b1655f14cd9_37 20220801 := by
  unfold check_5b1655f14cd9_37 reached
  decide

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文
第三十五条　有下列情形之一的，县级以上气象主管机构应当在本级人民政府的领导和协调下，根据实际情况组织实施人工影响天气作业：
（一）已出现干旱，预计旱情将会加重的；
（二）可能出现严重冰雹天气的；
（三）发生森林草原火灾或者长期处于高火险时段的；
（四）出现突发性公共污染事件的；
（五）自然生态环境需要修复或者改善的；
（六）其他需要实施人工影响天气作业的情形。
任一情形 · 「有下列情形之一的，县级以上气象主管机构应当在本级人民政府的领导和协调下，根据实际情况组织实施人工影响天气作业：」
-/
def check_fbe069d32dbf_35 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fbe069d32dbf_35 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fbe069d32dbf_35 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fbe069d32dbf_35, and_assoc]
example : (check_fbe069d32dbf_35 false false false false false false, check_fbe069d32dbf_35 false false false false false true, check_fbe069d32dbf_35 true false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文
第三十八条　有下列情形之一的，由县级以上气象主管机构按照权限责令改正，给予警告，可以处一万元以上三万元以下罚款；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）应当安装防雷装置而拒不安装的；
（二）拒绝防雷装置检测，或者防雷装置检测不合格又拒不改正的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_fbe069d32dbf_38 := inBand 1000000 3000000
theorem rule_fbe069d32dbf_38 (fen : Nat) :
    check_fbe069d32dbf_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_fbe069d32dbf_38 999999, check_fbe069d32dbf_38 1000000, check_fbe069d32dbf_38 3000000, check_fbe069d32dbf_38 3000001) =
    (false, true, true, false) := by decide

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文
第四十条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_fbe069d32dbf_40 := reached 20220801
theorem rule_fbe069d32dbf_40 (d : Nat) (h : check_fbe069d32dbf_40 d) (later : Nat) (le : d ≤ later) :
    check_fbe069d32dbf_40 later := reached_later h le
example : ¬ check_fbe069d32dbf_40 20220731 ∧ check_fbe069d32dbf_40 20220801 := by
  unfold check_fbe069d32dbf_40 reached
  decide

/- 《甘肃省水利工程设施管理保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e
原文
第十七条　在水利工程设施管理范围内，除执行本条例第十六条规定外，禁止下列行为：
（一）倾倒垃圾、秸秆、废渣，堆放杂物或者掩埋污染水体的物体；
（二）侵占、毁坏水利工程设施；
（三）擅自操作水闸、启闭机等设备；
（四）建设与水利工程设施管理无关的建筑物、构筑物；
（五）擅自蓄水、引水、放水、截流、堵塞；
（六）法律、行政法规规定的其他禁止性行为。
禁止行为 · 「在水利工程设施管理范围内，除执行本条例第十六条规定外，禁止下列行为：」
-/
def check_a3309b8c371f_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a3309b8c371f_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a3309b8c371f_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a3309b8c371f_17, and_assoc]
example : (check_a3309b8c371f_17 false false false false false false, check_a3309b8c371f_17 false false false false false true, check_a3309b8c371f_17 true false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省水利工程设施管理保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e
原文
第二十四条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_a3309b8c371f_24 := reached 20220801
theorem rule_a3309b8c371f_24 (d : Nat) (h : check_a3309b8c371f_24 d) (later : Nat) (le : d ≤ later) :
    check_a3309b8c371f_24 later := reached_later h le
example : ¬ check_a3309b8c371f_24 20220731 ∧ check_a3309b8c371f_24 20220801 := by
  unfold check_a3309b8c371f_24 reached
  decide

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文
第十条　禁止下列危害航道通航安全的行为：
（一）在航道内设置渔具或者水产养殖设施的；
（二）在航道和航道保护范围内倾倒砂石、泥土、垃圾以及其他废弃物的；
（三）在通航建筑物及其引航道和船舶调度区内从事货物装卸、水上加油、船舶维修、捕鱼等，影响通航建筑物正常运行的；
（四）危害航道设施安全的；
（五）其他危害航道通航安全的行为。
禁止行为 · 「禁止下列危害航道通航安全的行为：」
-/
def check_644bd831af48_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_644bd831af48_10 (x1 x2 x3 x4 x5 : Bool) :
    check_644bd831af48_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_644bd831af48_10, and_assoc]
example : (check_644bd831af48_10 false false false false false, check_644bd831af48_10 false false false false true, check_644bd831af48_10 true false false false false) =
    (false, true, true) := by decide

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文
第十七条　从事港口经营应当依法办理市场主体登记，符合《中华人民共和国港口法》规定的经营许可条件，向市（州）人民政府交通运输主管部门提出书面申请，市（州）人民政府交通运输主管部门应当自受理申请之日起三十日内依法作出准予许可或者不予许可的决定。
日数余量 · 「自受理申请之日起三十日内」
-/
def check_644bd831af48_17 := remaining .day 30
theorem rule_644bd831af48_17 (used : Nat) :
    (∃ r : Int, check_644bd831af48_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_644bd831af48_17 .day 29, check_644bd831af48_17 .day 30, check_644bd831af48_17 .day 31, check_644bd831af48_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文
第十九条　申请经营载客十二人以下的客运船舶水路运输业务的企业，应当提交下列材料：
（一）水路运输业务经营许可申请书；
（二）企业社会信用代码；
（三）船舶检验证书、船舶所有权登记证书、船舶国籍证书、船员适任证书；
（四）组织机构设置、生产经营管理制度、安全生产制度和应急预案；
（五）旅客意外伤害强制险证明文件。
负责审批的部门应当自受理申请之日起二十日内审查完毕，作出准予许可或者不予许可的决定。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_644bd831af48_19 := remaining .day 20
theorem rule_644bd831af48_19 (used : Nat) :
    (∃ r : Int, check_644bd831af48_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_644bd831af48_19 .day 19, check_644bd831af48_19 .day 20, check_644bd831af48_19 .day 21, check_644bd831af48_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文
第二十一条　旅客班轮运输业务经营者应当自取得班轮航线经营许可之日起六十日内开航，并在开航十五日前公布所使用的船舶、班期、班次、运价等信息。
旅客班轮运输应当按照公布的班期、班次运行；变更班期、班次、运价的，应当在十五日前向社会公布；停止经营部分或者全部班轮航线的，应当在三十日前向社会公布并报原许可机关备案。
日数余量 · 「自取得班轮航线经营许可之日起六十日内」
-/
def check_644bd831af48_21 := remaining .day 60
theorem rule_644bd831af48_21 (used : Nat) :
    (∃ r : Int, check_644bd831af48_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_644bd831af48_21 .day 59, check_644bd831af48_21 .day 60, check_644bd831af48_21 .day 61, check_644bd831af48_21 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文
第三十五条　违反本条例有下列行为之一的，由交通运输主管部门予以处罚：
（一）违反第十条规定的，责令改正，对单位处五万元以下罚款，对个人处二千元以下罚款；造成损失的，依法承担赔偿责任。
（二）违反第十一条第二款规定，在航道和航道保护范围内采砂，损害航道通航条件的，责令停止违法行为，没收违法所得，可以扣押或者没收非法采砂船舶，并处五万元以上三十万元以下罚款；造成损失的，依法承担赔偿责任。
（三）违反第二十条第一款规定，未经许可擅自经营或者超越许可范围经营水路运输业务的，责令停止经营，没收违法所得，并处违法所得一倍以上五倍以下罚款；没有违法所得或者违法所得不足三万元的，处三万元以上十五万元以下罚款。
（四）违反第二十一条规定，旅客班轮运输业务经营者未提前向社会公布所使用的船舶、班期、班次和运价或者其变更信息的，责令改正，处两千元以上两万元以下罚款。
罚款区间 · 「五万元以上三十万元以下罚款」
-/
def check_644bd831af48_35 := inBand 5000000 30000000
theorem rule_644bd831af48_35 (fen : Nat) :
    check_644bd831af48_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_644bd831af48_35 4999999, check_644bd831af48_35 5000000, check_644bd831af48_35 30000000, check_644bd831af48_35 30000001) =
    (false, true, true, false) := by decide

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文
第三十九条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_644bd831af48_39 := reached 20211101
theorem rule_644bd831af48_39 (d : Nat) (h : check_644bd831af48_39 d) (later : Nat) (le : d ≤ later) :
    check_644bd831af48_39 later := reached_later h le
example : ¬ check_644bd831af48_39 20211031 ∧ check_644bd831af48_39 20211101 := by
  unfold check_644bd831af48_39 reached
  decide

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文
第三十四条　违反本条例第十八条第二款规定，将天然河道改为暗河（渠）的，由县级以上人民政府水行政主管部门责令停止违法行为，限期拆除违法建筑物、构筑物，恢复原状；逾期不拆除、不恢复原状的，强行拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_e2029201b2bb_34 := inBand 1000000 10000000
theorem rule_e2029201b2bb_34 (fen : Nat) :
    check_e2029201b2bb_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e2029201b2bb_34 999999, check_e2029201b2bb_34 1000000, check_e2029201b2bb_34 10000000, check_e2029201b2bb_34 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文
第三十六条　违反本条例第二十二条规定，且《中华人民共和国防洪法》未作规定的，由县级以上人民政府水行政主管部门责令停止违法行为，限期补办有关手续；逾期不补办或者补办未被批准的，责令限期拆除违法建筑物、构筑物；逾期不拆除的，强行拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_e2029201b2bb_36 := inBand 1000000 10000000
theorem rule_e2029201b2bb_36 (fen : Nat) :
    check_e2029201b2bb_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e2029201b2bb_36 999999, check_e2029201b2bb_36 1000000, check_e2029201b2bb_36 10000000, check_e2029201b2bb_36 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文
第三十八条　违反本条例第三十一条规定的，由县级以上人民政府水行政主管部门责令停止违法行为、采取补救措施，没收违法所得，并处五万元以上十万元以下的罚款；对有关责任人员，由其所在单位或者上级主管机关依法给予处分；构成犯罪的，依法追究刑事责任。
违反本条例第三十三条第一款规定的，由县级以上人民政府水行政主管部门责令停止违法行为、采取补救措施，没收违法所得，并处三万元以上十万元以下的罚款；对有关责任人员，由其所在单位或者上级主管机关依法给予处分；构成犯罪的，依法追究刑事责任。
法律、行政法规对河道采砂违法行为另有处罚规定的，依照其规定执行。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_e2029201b2bb_38 := inBand 5000000 10000000
theorem rule_e2029201b2bb_38 (fen : Nat) :
    check_e2029201b2bb_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_e2029201b2bb_38 4999999, check_e2029201b2bb_38 5000000, check_e2029201b2bb_38 10000000, check_e2029201b2bb_38 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文
第三十九条　违反本条例第三十三条第二款规定，擅自在河道管理范围内堆砂或者未即时清理、平整河道的，由县级以上人民政府水行政主管部门责令停止违法行为、采取补救措施，并处一万元以上五万元以下的罚款；对有关责任人员，由其所在单位或者上级主管机关依法给予处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_e2029201b2bb_39 := inBand 1000000 5000000
theorem rule_e2029201b2bb_39 (fen : Nat) :
    check_e2029201b2bb_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e2029201b2bb_39 999999, check_e2029201b2bb_39 1000000, check_e2029201b2bb_39 5000000, check_e2029201b2bb_39 5000001) =
    (false, true, true, false) := by decide

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文
第二十三条　法律援助人员在法律援助过程中不得有下列行为：
（一）无正当理由拒绝、拖延或者终止承办的法律援助事项；
（二）泄露国家秘密、商业秘密和个人隐私；
（三）利用法律援助事项牟取不正当利益；
（四）向受援人收取财物。
禁止行为 · 「法律援助人员在法律援助过程中不得有下列行为：」
-/
def check_a6b504e9dcdb_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a6b504e9dcdb_23 (x1 x2 x3 x4 : Bool) :
    check_a6b504e9dcdb_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a6b504e9dcdb_23, and_assoc]
example : (check_a6b504e9dcdb_23 false false false false, check_a6b504e9dcdb_23 false false false true, check_a6b504e9dcdb_23 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文
第二十五条　有下列情形之一的，法律援助人员应当及时向法律援助机构报告，经法律援助机构审查核实的，应当终止该项法律援助：
（一）受援人以欺骗或者其他不正当手段获得法律援助；
（二）受援人故意隐瞒与案件有关的重要事实或者提供虚假证据；
（三）受援人利用法律援助从事违法活动；
（四）受援人的经济状况发生变化，不再符合法律援助条件；
（五）案件终止审理或者已经被撤销；
（六）受援人自行委托律师或者其他代理人；
（七）受援人有正当理由要求终止法律援助；
（八）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，法律援助人员应当及时向法律援助机构报告，经法律援助机构审查核实的，应当终止该项法律援助：」
-/
def check_a6b504e9dcdb_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_a6b504e9dcdb_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_a6b504e9dcdb_25 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_a6b504e9dcdb_25, and_assoc]
example : (check_a6b504e9dcdb_25 false false false false false false false false, check_a6b504e9dcdb_25 false false false false false false false true, check_a6b504e9dcdb_25 true false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文
第三十二条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_a6b504e9dcdb_32 := reached 20230501
theorem rule_a6b504e9dcdb_32 (d : Nat) (h : check_a6b504e9dcdb_32 d) (later : Nat) (le : d ≤ later) :
    check_a6b504e9dcdb_32 later := reached_later h le
example : ¬ check_a6b504e9dcdb_32 20230430 ∧ check_a6b504e9dcdb_32 20230501 := by
  unfold check_a6b504e9dcdb_32 reached
  decide

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文
第十三条　禁止下列危害测量标志安全和使用效能的行为：
（一）损毁、擅自移动永久性测量标志或者正在使用中的临时性测量标志；
（二）侵占永久性测量标志用地；
（三）在永久性测量标志安全控制范围内从事危害测量标志安全和使用效能的活动；
（四）擅自拆迁永久性测量标志或者使永久性测量标志失去使用效能，或者拒绝支付迁建费用；
（五）违反操作规程使用永久性测量标志，造成永久性测量标志毁损；
（六）法律、行政法规规定的其他危害测量标志安全和使用效能的行为。
禁止行为 · 「禁止下列危害测量标志安全和使用效能的行为：」
-/
def check_7426b1d4b6c0_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7426b1d4b6c0_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7426b1d4b6c0_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7426b1d4b6c0_13, and_assoc]
example : (check_7426b1d4b6c0_13 false false false false false false, check_7426b1d4b6c0_13 false false false false false true, check_7426b1d4b6c0_13 true false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文
第二十二条　经营者在提供商品或者服务时，不得有下列行为：
（一）侮辱或者诽谤消费者；
（二）搜查消费者的身体或者其携带的物品；
（三）侵犯消费者人身自由。
禁止行为 · 「经营者在提供商品或者服务时，不得有下列行为：」
-/
def check_f0d85173c229_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f0d85173c229_22 (x1 x2 x3 : Bool) :
    check_f0d85173c229_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f0d85173c229_22, and_assoc]
example : (check_f0d85173c229_22 false false false, check_f0d85173c229_22 false false true, check_f0d85173c229_22 true false false) =
    (false, true, true) := by decide

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文
第三十二条　经营者提供的商品或者服务有下列情形之一，消费者提出重作、退款要求的，经营者应当给予重作、退款：
（一）经鉴定机构鉴定为不合格商品或者服务的；
（二）经营者采取欺诈手段提供商品或者服务的；
（三）商品在国家规定、合同约定或者经营者承诺的保修期内发生质量问题，经营者拒绝修理或者不具备修理能力又不委托他人修理的；
（四）合同约定或者经营者承诺退货、退款的。
任一情形 · 「经营者提供的商品或者服务有下列情形之一，消费者提出重作、退款要求的，经营者应当给予重作、退款：」
-/
def check_f0d85173c229_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f0d85173c229_32 (x1 x2 x3 x4 : Bool) :
    check_f0d85173c229_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f0d85173c229_32, and_assoc]
example : (check_f0d85173c229_32 false false false false, check_f0d85173c229_32 false false false true, check_f0d85173c229_32 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文
第三十四条　经营者应当在国家规定或者经营者承诺的期限内，及时履行修理、更换、重作、退货、退款的义务，不得故意拖延。
国家未规定或者经营者未向消费者承诺修理、更换、重作、退货、退款义务期限的，经营者自接到消费者向其提出履行义务要求之日起十五日内应当作出答复，或者自接到处理消费争议的行政部门、消费者协会要求其履行义务的通知之日起十五日内应当作出答复。经营者十五日内不作出答复的，视为故意拖延或者无理拒绝。
经营者以消费者购买商品为条件，用奖励、赠与等促销形式向消费者提供商品的，不免除经营者对该奖品、赠品应当承担的修理、更换、重作、补足商品数量、退货、赔偿损失以及其他责任。
日数余量 · 「自接到消费者向其提出履行义务要求之日起十五日内」
-/
def check_f0d85173c229_34 := remaining .day 15
theorem rule_f0d85173c229_34 (used : Nat) :
    (∃ r : Int, check_f0d85173c229_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f0d85173c229_34 .day 14, check_f0d85173c229_34 .day 15, check_f0d85173c229_34 .day 16, check_f0d85173c229_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文
第三十五条　经营者采用网络、电视、电话、邮购等方式销售商品，消费者有权自收到商品之日起七日内退货，且无需说明理由，但下列商品除外：
（一）消费者定作的；
（二）鲜活易腐的；
（三）在线下载或者消费者拆封的音像制品、计算机软件等数字化商品；
（四）交付的报纸、期刊。
除前款所列商品外，其他根据商品性质并经消费者在购买时确认不宜退货的商品，不适用无理由退货。
消费者退货的商品应当不污不损且不影响再次销售，该次消费获得的赠品等应当同时返还。经营者应当自收到退回商品之日起七日内返还消费者支付的商品价款。退回商品的运费由消费者承担；经营者和消费者另有约定的，从其约定。
日数余量 · 「自收到商品之日起七日内」
-/
def check_f0d85173c229_35 := remaining .day 7
theorem rule_f0d85173c229_35 (used : Nat) :
    (∃ r : Int, check_f0d85173c229_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_f0d85173c229_35 .day 6, check_f0d85173c229_35 .day 7, check_f0d85173c229_35 .day 8, check_f0d85173c229_35 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文
第四十七条　营利性教育培训机构应当如实告知受教育者培养目标、教育项目、课程设置、师资状况、办学与教学地址、学习时限、收费项目和标准等情况。有下列行为之一的，经营者依法承担赔偿责任：
（一）以虚假招生简章或者广告欺诈受教育者；
（二）擅自提高收费标准或者增加收费项目；
（三）擅自降低教学标准，使用不合格的教学人员从事教学活动，或者不提供相应的教学设备和设施；
（四）以不正当理由使受教育者提前终止或者延迟学业；
（五）法律、行政法规规定的其他侵害受教育者合法权益的行为。
任一情形 · 「有下列行为之一的，经营者依法承担赔偿责任：」
-/
def check_f0d85173c229_47 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f0d85173c229_47 (x1 x2 x3 x4 x5 : Bool) :
    check_f0d85173c229_47 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f0d85173c229_47, and_assoc]
example : (check_f0d85173c229_47 false false false false false, check_f0d85173c229_47 false false false false true, check_f0d85173c229_47 true false false false false) =
    (false, true, true) := by decide

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文
第六十条　消费者协会对消费者的投诉，应当在七个工作日内作出是否受理的决定，并告知投诉者。
消费者协会决定受理的，应当在三十日内进行调查、调解；投诉事项紧急的，应当立即进行调查、调解；不予受理或者受理后调解不成的，应当说明理由，并告知消费者可以选择的其他解决争议的途径。
工作日数余量 · 「七个工作日内」
-/
def check_f0d85173c229_60 := remaining .workday 7
theorem rule_f0d85173c229_60 (used : Nat) :
    (∃ r : Int, check_f0d85173c229_60 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_f0d85173c229_60 .workday 6, check_f0d85173c229_60 .workday 7, check_f0d85173c229_60 .workday 8, check_f0d85173c229_60 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文
第六十一条　有关行政部门对消费者或者消费者协会提请处理的投诉，应当在接到投诉后七个工作日内，作出是否受理的决定，并告知投诉者或者消费者协会。
有关行政部门对消费者或者消费者协会提请处理的投诉，应当在收到消费者投诉之日起六十日内终结；调解不成的应当终止调解。
工作日数余量 · 「七个工作日内」
-/
def check_f0d85173c229_61 := remaining .workday 7
theorem rule_f0d85173c229_61 (used : Nat) :
    (∃ r : Int, check_f0d85173c229_61 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_f0d85173c229_61 .workday 6, check_f0d85173c229_61 .workday 7, check_f0d85173c229_61 .workday 8, check_f0d85173c229_61 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文
第六十五条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_f0d85173c229_65 := reached 20220801
theorem rule_f0d85173c229_65 (d : Nat) (h : check_f0d85173c229_65 d) (later : Nat) (le : d ≤ later) :
    check_f0d85173c229_65 later := reached_later h le
example : ¬ check_f0d85173c229_65 20220731 ∧ check_f0d85173c229_65 20220801 := by
  unfold check_f0d85173c229_65 reached
  decide

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文
第六十九条　违反本条例第三十五条规定，生产、销售不合格的消防产品或者国家明令淘汰的消防产品的，由市场监管部门依照《中华人民共和国产品质量法》的规定从重处罚。
人员密集场所使用不合格的消防产品或者国家明令淘汰的消防产品的，责令限期改正；逾期不改正的，处五千元以上五万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处五百元以上二千元以下罚款；情节严重的，责令停产停业。
非人员密集场所使用不合格的消防产品或者国家明令淘汰的消防产品的，由消防救援机构责令限期改正；逾期不改正的，对非经营性场所处五百元以上一千元以下罚款，对经营性场所处五千元以上一万元以下罚款，并对直接负责的主管人员和其他直接责任人员处五百元以下罚款。
消防救援机构对于本条第二款规定的情形，除依法对使用者予以处罚外，应当将发现不合格的消防产品和国家明令淘汰的消防产品的情况通报市场监管部门。市场监管部门应当对生产者、销售者依法及时查处。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_94c68ecf1065_69 := inBand 500000 5000000
theorem rule_94c68ecf1065_69 (fen : Nat) :
    check_94c68ecf1065_69 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_94c68ecf1065_69 499999, check_94c68ecf1065_69 500000, check_94c68ecf1065_69 5000000, check_94c68ecf1065_69 5000001) =
    (false, true, true, false) := by decide

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文
第七十四条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_94c68ecf1065_74 := reached 20211001
theorem rule_94c68ecf1065_74 (d : Nat) (h : check_94c68ecf1065_74 d) (later : Nat) (le : d ≤ later) :
    check_94c68ecf1065_74 later := reached_later h le
example : ¬ check_94c68ecf1065_74 20210930 ∧ check_94c68ecf1065_74 20211001 := by
  unfold check_94c68ecf1065_74 reached
  decide

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文
第八条　价格认定人员在涉案财物价格认定活动中应当遵守职业道德、执业纪律和技术操作规范，不得有下列行为：
（一）收受、索取当事人的财物或者牟取其他不正当利益；
（二）利用在价格认定活动中取得的相关信息资料或者了解的情况从事价格认定以外的活动；
（三）泄露国家秘密、商业秘密和个人隐私；
（四）法律、法规和国家有关规定禁止的其他行为。
禁止行为 · 「价格认定人员在涉案财物价格认定活动中应当遵守职业道德、执业纪律和技术操作规范，不得有下列行为：」
-/
def check_1aced5cf45ae_8 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1aced5cf45ae_8 (x1 x2 x3 x4 : Bool) :
    check_1aced5cf45ae_8 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1aced5cf45ae_8, and_assoc]
example : (check_1aced5cf45ae_8 false false false false, check_1aced5cf45ae_8 false false false true, check_1aced5cf45ae_8 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文
第十二条　价格认定机构收到价格认定协助书后，应当对协助书的内容及涉案财物进行审核查验，并当场作出是否受理的决定;当场不能决定的，应当于二个工作日内作出决定。决定受理的，应当向提出机关出具受理通知书；不予受理的，应当以书面形式告知提出机关，并说明理由。
工作日数余量 · 「二个工作日内」
-/
def check_1aced5cf45ae_12 := remaining .workday 2
theorem rule_1aced5cf45ae_12 (used : Nat) :
    (∃ r : Int, check_1aced5cf45ae_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_1aced5cf45ae_12 .workday 1, check_1aced5cf45ae_12 .workday 2, check_1aced5cf45ae_12 .workday 3, check_1aced5cf45ae_12 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文
第十三条　价格认定机构应当按照提出机关所在的行政区域，分级受理价格认定。
有下列情形之一的，价格认定机构不予受理：
（一）提出机关不符合前款要求的；
（二）超越价格认定机构认定范围的；
（三）提出机关不予配合，隐瞒或者拒绝提供相关资料的；
（四）涉案财物已经灭失，提出机关无法提供详实资料的；
（五）依照法律、法规和国家有关规定无需进行价格认定的；
（六）具有其他不予受理情形的。
任一情形 · 「有下列情形之一的，价格认定机构不予受理：」
-/
def check_1aced5cf45ae_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1aced5cf45ae_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1aced5cf45ae_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1aced5cf45ae_13, and_assoc]
example : (check_1aced5cf45ae_13 false false false false false false, check_1aced5cf45ae_13 false false false false false true, check_1aced5cf45ae_13 true false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文
第二十一条　提出机关对价格认定机构作出的涉案财物价格认定结论有异议的，自收到价格认定结论书之日起六十日内，可以向作出该价格认定结论的上一级价格认定机构提出复核。
对复核结论有异议的，自收到价格认定复核结论之日起六十日内，可以向作出该价格认定复核结论的上一级价格认定机构提出复核。
价格认定复核机构应当在收到复核申请之日起六十日内作出复核结论，并送交提出机关。提出机关与价格认定复核机构另有约定的，从其约定。
对同一价格认定事项不得向已作出复核决定的价格认定机构重复提出复核。逐级提出复核次数不得超过两次。
日数余量 · 「自收到价格认定结论书之日起六十日内」
-/
def check_1aced5cf45ae_21 := remaining .day 60
theorem rule_1aced5cf45ae_21 (used : Nat) :
    (∃ r : Int, check_1aced5cf45ae_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_1aced5cf45ae_21 .day 59, check_1aced5cf45ae_21 .day 60, check_1aced5cf45ae_21 .day 61, check_1aced5cf45ae_21 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文
第二十二条　有下列情形之一的，价格认定机构不予受理复核：
（一）对非本行政区域内下一级价格认定机构出具的价格认定结论或者复核决定提出复核的；
（二）超出复核申请期限的；
（三）价格认定复核申请书所提异议事项不属于价格认定范围的；
（四）提出机关没有明确提出复核的事实依据和具体理由的；
（五）提出复核的价格认定事项中，价格认定标的、基准日或者价格内涵与原价格认定协助书或者复核申请书所载内容不一致的；
（六）对影响价格认定结论的事实存在争议，提出机关无法确认或缺少相关专业部门出具的鉴定报告的；
（七）国务院价格主管部门的价格认定机构已作出最终复核的；
（八）司法机关按照当时法律已经结案，且未进行另外司法程序的；
（九）其他不予受理复核的情形。
任一情形 · 「有下列情形之一的，价格认定机构不予受理复核：」
-/
def check_1aced5cf45ae_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_1aced5cf45ae_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_1aced5cf45ae_22 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_1aced5cf45ae_22, and_assoc]
example : (check_1aced5cf45ae_22 false false false false false false false false false, check_1aced5cf45ae_22 false false false false false false false false true, check_1aced5cf45ae_22 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文
第二十四条　任何单位和个人发现价格认定机构或者价格认定人员在涉案财物价格认定活动中有违反本条例第七条、第八条、第九条规定行为的，有权向价格主管部门举报或者投诉。
价格主管部门应当自接到举报或者投诉之日起三十日内调查处理，并将处理结果书面告知举报人或者投诉人。
日数余量 · 「自接到举报或者投诉之日起三十日内」
-/
def check_1aced5cf45ae_24 := remaining .day 30
theorem rule_1aced5cf45ae_24 (used : Nat) :
    (∃ r : Int, check_1aced5cf45ae_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1aced5cf45ae_24 .day 29, check_1aced5cf45ae_24 .day 30, check_1aced5cf45ae_24 .day 31, check_1aced5cf45ae_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece
原文
第十一条　申领清真食品标志牌的当事人，应当向县级以上民族事务行政主管部门提供本条例第五条所规定的相关材料。
县级以上民族事务行政主管部门应当在接到申请材料之日起15个工作日内作出批准或不予批准的决定。批准的，应当核发清真食品标志牌；不予批准的，应当说明理由。
工作日数余量 · 「15个工作日内」
-/
def check_feaacc421ac2_11 := remaining .workday 15
theorem rule_feaacc421ac2_11 (used : Nat) :
    (∃ r : Int, check_feaacc421ac2_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_feaacc421ac2_11 .workday 14, check_feaacc421ac2_11 .workday 15, check_feaacc421ac2_11 .workday 16, check_feaacc421ac2_11 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece
原文
第十二条　生产、加工、经营清真食品的当事人不再生产、加工、经营清真食品的，应当在停业后五日内向县级以上民族事务行政主管部门备案，并将清真食品标志牌交回原核发单位。
日数余量 · 「五日内」
-/
def check_feaacc421ac2_12 := remaining .day 5
theorem rule_feaacc421ac2_12 (used : Nat) :
    (∃ r : Int, check_feaacc421ac2_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_feaacc421ac2_12 .day 4, check_feaacc421ac2_12 .day 5, check_feaacc421ac2_12 .day 6, check_feaacc421ac2_12 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece
原文
第十六条　违反本条例第十条第三款、第十三条第二款规定的，由县级以上民族事务行政主管部门没收违法所得，并处1000元以上、5000元以下罚款。
违反本条例第十三条第一款规定的，由工商行政管理部门依法处罚。
罚款区间 · 「1000元以上、5000元以下罚款」
-/
def check_feaacc421ac2_16 := inBand 100000 500000
theorem rule_feaacc421ac2_16 (fen : Nat) :
    check_feaacc421ac2_16 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_feaacc421ac2_16 99999, check_feaacc421ac2_16 100000, check_feaacc421ac2_16 500000, check_feaacc421ac2_16 500001) =
    (false, true, true, false) := by decide

/- 《甘肃省烟草专卖若干规定》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018064dd6db15ce1
原文
第九条　烟草专卖行政执法人员执行公务应当遵守下列规定：
（一）执法人员不得少于两人，并且应当出示人民政府颁发的行政执法证件或者烟草专卖行政主管部门颁发的检查证件；
（二）依法实施先行登记保存时，应当经本级烟草专卖行政主管部门负责人批准，告知当事人实施先行登记保存的事实、理由和依据等事项，并在七个工作日内作出处理决定。
工作日数余量 · 「七个工作日内」
-/
def check_a0dd52356138_9 := remaining .workday 7
theorem rule_a0dd52356138_9 (used : Nat) :
    (∃ r : Int, check_a0dd52356138_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_a0dd52356138_9 .workday 6, check_a0dd52356138_9 .workday 7, check_a0dd52356138_9 .workday 8, check_a0dd52356138_9 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省烟草专卖若干规定》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018064dd6db15ce1
原文
第十六条　本规定自2022年5月1日起施行。
施行日 · 「本规定自2022年5月1日起施行。」
-/
def check_a0dd52356138_16 := reached 20220501
theorem rule_a0dd52356138_16 (d : Nat) (h : check_a0dd52356138_16 d) (later : Nat) (le : d ≤ later) :
    check_a0dd52356138_16 later := reached_later h le
example : ¬ check_a0dd52356138_16 20220430 ∧ check_a0dd52356138_16 20220501 := by
  unfold check_a0dd52356138_16 reached
  decide

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文
第十三条　燃气设施建设工程竣工后，建设单位应当依法组织竣工验收。未经验收或者验收不合格的，不得交付使用。
建设单位应当在燃气设施建设工程竣工验收合格之日起十五日内，将竣工验收情况报燃气主管部门备案。
建设单位应当按照国家有关建设工程档案管理的规定，收集、整理燃气设施建设工程项目相关文件资料，建立完善建设工程档案，并应当在竣工验收后三个月内向城建档案管理机构移交符合规定的建设工程档案。
日数余量 · 「十五日内」
-/
def check_35cd305b4b5f_13 := remaining .day 15
theorem rule_35cd305b4b5f_13 (used : Nat) :
    (∃ r : Int, check_35cd305b4b5f_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_35cd305b4b5f_13 .day 14, check_35cd305b4b5f_13 .day 15, check_35cd305b4b5f_13 .day 16, check_35cd305b4b5f_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文
第十六条　从事燃气经营活动的企业应当具备下列条件：
（一）符合燃气专项规划要求；
（二）有符合国家标准的燃气气源和燃气设施；
（三）有固定的经营场所，有完善的安全管理制度和健全的经营方案；
（四）主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；
（五）法律法规规定的其他条件。
全部条件 · 「从事燃气经营活动的企业应当具备下列条件：」
-/
def check_35cd305b4b5f_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_35cd305b4b5f_16 (x1 x2 x3 x4 x5 : Bool) :
    check_35cd305b4b5f_16 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_35cd305b4b5f_16, and_assoc]
example : (check_35cd305b4b5f_16 true true true true true, check_35cd305b4b5f_16 true true true true false, check_35cd305b4b5f_16 false true true true true) =
    (true, false, false) := by decide

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文
第二十三条　燃气经营者不得有下列行为：
（一）拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品或者接受其提供服务；
（七）擅自为非自有气瓶充装燃气；
（八）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（九）冒用其他企业名称或者标识从事燃气经营、服务活动；
（十）向餐饮用户提供禁止使用的五十千克“气液双相”气瓶、可调节出口压力的调压器；
（十一）法律、行政法规规定的其他行为。
禁止行为 · 「燃气经营者不得有下列行为：」
-/
def check_35cd305b4b5f_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_35cd305b4b5f_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_35cd305b4b5f_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_35cd305b4b5f_23, and_assoc]
example : (check_35cd305b4b5f_23 false false false false false false false false false false false, check_35cd305b4b5f_23 false false false false false false false false false false true, check_35cd305b4b5f_23 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文
第二十九条　禁止个人从事管道燃气经营活动。
个人从事瓶装燃气经营活动的，应当依照法律法规的规定取得燃气经营许可，同时还应当具备下列条件：
（一）有符合安全要求的固定经营场所；
（二）有合法的瓶装燃气供应渠道；
（三）有完善的安全管理制度；
（四）法律法规规定的其他条件。
全部条件 · 「个人从事瓶装燃气经营活动的，应当依照法律法规的规定取得燃气经营许可，同时还应当具备下列条件：」
-/
def check_35cd305b4b5f_29 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_35cd305b4b5f_29 (x1 x2 x3 x4 : Bool) :
    check_35cd305b4b5f_29 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_35cd305b4b5f_29, and_assoc]
example : (check_35cd305b4b5f_29 true true true true, check_35cd305b4b5f_29 true true true false, check_35cd305b4b5f_29 false true true true) =
    (true, false, false) := by decide

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文
第四十三条　新建、扩建、改建建设工程，不得影响燃气设施安全。
建设工程开工前，建设单位或者施工单位向城建档案管理机构以及管道燃气经营者查询地下燃气设施的相关情况，城建档案管理机构以及管道燃气经营者应当在接到查询申请之日起三日内给予书面答复，并提供相关资料。
建设工程施工范围内有地下燃气管线等重要燃气设施的，建设单位会同施工单位与管道燃气经营者共同制定燃气设施保护方案。建设单位、施工单位应当采取相应的安全保护措施，确保燃气设施运行安全；管道燃气经营者应当派专业人员进行现场指导，对影响燃气设施安全的施工作业现场，还应当派专人进行管护。法律法规另有规定的，依照其规定执行。
日数余量 · 「三日内」
-/
def check_35cd305b4b5f_43 := remaining .day 3
theorem rule_35cd305b4b5f_43 (used : Nat) :
    (∃ r : Int, check_35cd305b4b5f_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_35cd305b4b5f_43 .day 2, check_35cd305b4b5f_43 .day 3, check_35cd305b4b5f_43 .day 4, check_35cd305b4b5f_43 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文
第五十五条　违反本条例规定，餐饮等行业的生产经营单位未安装燃气泄漏报警和切断装置的，由负有燃气管理职责的部门责令限期改正，处五万元以下罚款；逾期未改正的，处五万元以上二十万元以下罚款，对直接负责的主管人员和其他直接责任人员处一万元以上二万元以下罚款；情节严重的，责令停产停业整顿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_35cd305b4b5f_55 := inBand 5000000 20000000
theorem rule_35cd305b4b5f_55 (fen : Nat) :
    check_35cd305b4b5f_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_35cd305b4b5f_55 4999999, check_35cd305b4b5f_55 5000000, check_35cd305b4b5f_55 20000000, check_35cd305b4b5f_55 20000001) =
    (false, true, true, false) := by decide

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文
第六十条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_35cd305b4b5f_60 := reached 20240501
theorem rule_35cd305b4b5f_60 (d : Nat) (h : check_35cd305b4b5f_60 d) (later : Nat) (le : d ≤ later) :
    check_35cd305b4b5f_60 later := reached_later h le
example : ¬ check_35cd305b4b5f_60 20240430 ∧ check_35cd305b4b5f_60 20240501 := by
  unfold check_35cd305b4b5f_60 reached
  decide

/- 《甘肃省甘味农产品品牌培育管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b73a910e298f
原文
第十五条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_8507c6f5107d_15 := reached 20241101
theorem rule_8507c6f5107d_15 (d : Nat) (h : check_8507c6f5107d_15 d) (later : Nat) (le : d ≤ later) :
    check_8507c6f5107d_15 later := reached_later h le
example : ¬ check_8507c6f5107d_15 20241031 ∧ check_8507c6f5107d_15 20241101 := by
  unfold check_8507c6f5107d_15 reached
  decide

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文
第四十一条　供水单位、涉水产品以及现制现售饮用水生产经营者违反本条例规定，有下列情形之一的，由县级以上人民政府相关部门依法予以处罚，对负有直接责任的管理人员和其他责任人员，依法给予处分：
（一）未建立生活饮用水卫生管理制度、生活饮用水安全突发事件应急方案的；
（二）未建立或者未按照要求建立卫生管理档案的；
（三）未按照规定进行水质检测和公示的，或者未按照规定报送水质全分析检验资料的；
（四）现制现售饮用水生产经营者未按照规定及时更换滤芯的；
（五）未配备消毒设施设备或者未按照规定配备并保证设施设备正常运转的；
（六）未按照规定对二次供水设施进行清洗消毒的；
（七）二次供水设施蓄水池或者水箱溢流管、排空管与下水管道直接连通的。
任一情形 · 「供水单位、涉水产品以及现制现售饮用水生产经营者违反本条例规定，有下列情形之一的，由县级以上人民政府相关部门依法予以处罚，对负有直接责任的管理人员和其他责任人员，依法给予处分：」
-/
def check_793aa82f8cb6_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_793aa82f8cb6_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_793aa82f8cb6_41 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_793aa82f8cb6_41, and_assoc]
example : (check_793aa82f8cb6_41 false false false false false false false, check_793aa82f8cb6_41 false false false false false false true, check_793aa82f8cb6_41 true false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文
第四十五条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_793aa82f8cb6_45 := reached 20250601
theorem rule_793aa82f8cb6_45 (d : Nat) (h : check_793aa82f8cb6_45 d) (later : Nat) (le : d ≤ later) :
    check_793aa82f8cb6_45 later := reached_later h le
example : ¬ check_793aa82f8cb6_45 20250531 ∧ check_793aa82f8cb6_45 20250601 := by
  unfold check_793aa82f8cb6_45 reached
  decide

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文
第四十五条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_85c5596222b0_45 := reached 20251001
theorem rule_85c5596222b0_45 (d : Nat) (h : check_85c5596222b0_45 d) (later : Nat) (le : d ≤ later) :
    check_85c5596222b0_45 later := reached_later h le
example : ¬ check_85c5596222b0_45 20250930 ∧ check_85c5596222b0_45 20251001 := by
  unfold check_85c5596222b0_45 reached
  decide

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文
第二十四条　禁止下列危害电信设施安全的行为：
(一)在划定的电信设施安全保护范围内挖沙、挖沟、取土、建造房屋、爆破、堆放易燃易爆物品等；
(二)在标明埋有地下管道、光缆电缆等标志的地面上倾倒含酸、碱、盐等腐蚀性的废液、废渣；
(三)擅自改动或者迁移电信设施；
(四)擅自涂改、移动、拆除或者损毁电信设施保护标志；
(五)其他危害电信设施安全的行为。
禁止行为 · 「禁止下列危害电信设施安全的行为：」
-/
def check_2b94c47f8c63_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2b94c47f8c63_24 (x1 x2 x3 x4 x5 : Bool) :
    check_2b94c47f8c63_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2b94c47f8c63_24, and_assoc]
example : (check_2b94c47f8c63_24 false false false false false, check_2b94c47f8c63_24 false false false false true, check_2b94c47f8c63_24 true false false false false) =
    (false, true, true) := by decide

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文
第四十一条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_2b94c47f8c63_41 := reached 20221101
theorem rule_2b94c47f8c63_41 (d : Nat) (h : check_2b94c47f8c63_41 d) (later : Nat) (le : d ≤ later) :
    check_2b94c47f8c63_41 later := reached_later h le
example : ¬ check_2b94c47f8c63_41 20221031 ∧ check_2b94c47f8c63_41 20221101 := by
  unfold check_2b94c47f8c63_41 reached
  decide

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文
第五十一条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_24a561237054_51 := reached 20230501
theorem rule_24a561237054_51 (d : Nat) (h : check_24a561237054_51 d) (later : Nat) (le : d ≤ later) :
    check_24a561237054_51 later := reached_later h le
example : ¬ check_24a561237054_51 20230430 ∧ check_24a561237054_51 20230501 := by
  unfold check_24a561237054_51 reached
  decide

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文
第四十八条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_0a64da2d4846_48 := reached 20261101
theorem rule_0a64da2d4846_48 (d : Nat) (h : check_0a64da2d4846_48 d) (later : Nat) (le : d ≤ later) :
    check_0a64da2d4846_48 later := reached_later h le
example : ¬ check_0a64da2d4846_48 20261031 ∧ check_0a64da2d4846_48 20261101 := by
  unfold check_0a64da2d4846_48 reached
  decide

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文
第五十三条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_564b468649c5_53 := reached 20260901
theorem rule_564b468649c5_53 (d : Nat) (h : check_564b468649c5_53 d) (later : Nat) (le : d ≤ later) :
    check_564b468649c5_53 later := reached_later h le
example : ¬ check_564b468649c5_53 20260831 ∧ check_564b468649c5_53 20260901 := by
  unfold check_564b468649c5_53 reached
  decide

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文
第四十六条　信用主体认为社会信用信息的采集、归集、披露、使用等过程中存在错误、遗漏等情形或者侵犯其合法权益的，可以向公共信用信息管理机构、公共信用信息提供单位、市场信用信息提供单位提出异议申请，并提交相关证明材料。
公共信用信息管理机构、公共信用信息提供单位、市场信用信息提供单位收到异议申请后，应当在收到异议申请之日起的一个工作日内作出异议标注，在收到异议申请之日起七个工作日内做出是否更正的决定，并将异议处理结果告知异议申请人；做出不予更正决定的，应当书面说明理由。
工作日数余量 · 「一个工作日内」
-/
def check_8569de9331d4_46 := remaining .workday 1
theorem rule_8569de9331d4_46 (used : Nat) :
    (∃ r : Int, check_8569de9331d4_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_8569de9331d4_46 .workday 0, check_8569de9331d4_46 .workday 1, check_8569de9331d4_46 .workday 2, check_8569de9331d4_46 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文
第六十八条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_8569de9331d4_68 := reached 20220101
theorem rule_8569de9331d4_68 (d : Nat) (h : check_8569de9331d4_68 d) (later : Nat) (le : d ≤ later) :
    check_8569de9331d4_68 later := reached_later h le
example : ¬ check_8569de9331d4_68 20211231 ∧ check_8569de9331d4_68 20220101 := by
  unfold check_8569de9331d4_68 reached
  decide

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文
第十一条　申请最低生活保障以家庭为单位，按照下列程序办理：
（一）共同生活的家庭成员向户籍所在地的乡镇人民政府、街道办事处提出书面申请，并如实提交家庭成员基本情况、家庭收入情况和家庭财产状况等书面材料；家庭成员申请有困难的，可以委托村民委员会、居民委员会代为提出申请。
（二）乡镇人民政府、街道办事处在收到申请后，应当自接到申请之日起二十个工作日内，通过入户调查、邻里访问、信函索证、群众评议、信息核查等方式，对申请人的家庭收入状况、财产状况进行调查核实，提出初审意见，并在申请人所在村、社区公示七日后报县级人民政府民政部门审批。
（三）县级人民政府民政部门应当自收到初审意见之日起十五个工作日内予以审批。对符合条件的申请予以批准，并在申请人所在村、社区公布；对不符合条件的申请不予批准，并书面说明理由。
工作日数余量 · 「自接到申请之日起二十个工作日内」
-/
def check_341d47226214_11 := remaining .workday 20
theorem rule_341d47226214_11 (used : Nat) :
    (∃ r : Int, check_341d47226214_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_341d47226214_11 .workday 19, check_341d47226214_11 .workday 20, check_341d47226214_11 .workday 21, check_341d47226214_11 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文
第十一条　除医学院校、科研机构因教学、科研需要外，购置、使用超声诊断仪应当符合下列条件：
（一）取得《医疗机构执业许可证》或者《计划生育技术服务机构执业许可证》；
（二）诊疗科目设有超声诊断专业项目；
（三）超声诊断人员应当具有执业医师、助理执业医师资格或者持有《计划生育技术服务人员合格证》。
全部条件 · 「除医学院校、科研机构因教学、科研需要外，购置、使用超声诊断仪应当符合下列条件：」
-/
def check_53e39423bf9b_11 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_53e39423bf9b_11 (x1 x2 x3 : Bool) :
    check_53e39423bf9b_11 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_53e39423bf9b_11, and_assoc]
example : (check_53e39423bf9b_11 true true true, check_53e39423bf9b_11 true true false, check_53e39423bf9b_11 false true true) =
    (true, false, false) := by decide

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文
第十六条　利用超声技术和其他技术手段为他人进行非医学需要胎儿性别鉴定或者选择性别终止妊娠的，由县级以上人口和计划生育行政部门或者卫生行政部门依据职权责令改正，给予警告，没收违法所得；违法所得1万元以上的，处违法所得二倍以上六倍以下的罚款；没有违法所得或者违法所得不足1万元的，处1万元以上3万元以下的罚款；情节严重的，由原发证机关吊销执业证书。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_53e39423bf9b_16 := inBand 1000000 3000000
theorem rule_53e39423bf9b_16 (fen : Nat) :
    check_53e39423bf9b_16 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_53e39423bf9b_16 999999, check_53e39423bf9b_16 1000000, check_53e39423bf9b_16 3000000, check_53e39423bf9b_16 3000001) =
    (false, true, true, false) := by decide

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文
第十七条　组织、介绍妊娠十四周以上妇女进行非医学需要胎儿性别鉴定或者选择性别终止妊娠的，由县级以上人口和计划生育行政部门或者卫生行政部门依据职权没收违法所得，并处5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_53e39423bf9b_17 := inBand 500000 1000000
theorem rule_53e39423bf9b_17 (fen : Nat) :
    check_53e39423bf9b_17 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_53e39423bf9b_17 499999, check_53e39423bf9b_17 500000, check_53e39423bf9b_17 1000000, check_53e39423bf9b_17 1000001) =
    (false, true, true, false) := by decide

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文
第十九条　购置、使用超声诊断仪和开展染色体检测业务未备案的，由县级人口和计划生育行政部门或者卫生行政部门依据职权责令改正；拒不改正的，处500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_53e39423bf9b_19 := inBand 50000 100000
theorem rule_53e39423bf9b_19 (fen : Nat) :
    check_53e39423bf9b_19 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_53e39423bf9b_19 49999, check_53e39423bf9b_19 50000, check_53e39423bf9b_19 100000, check_53e39423bf9b_19 100001) =
    (false, true, true, false) := by decide

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文
第三十五条　社区戒毒、社区康复人员戒毒、康复期满后，由执行地公安机关出具解除社区戒毒、社区康复通知书送达本人及其家属，并在七日内通知社区戒毒、社区康复执行地乡（镇）人民政府、街道办事处。
日数余量 · 「七日内」
-/
def check_1856cfe5cbc9_35 := remaining .day 7
theorem rule_1856cfe5cbc9_35 (used : Nat) :
    (∃ r : Int, check_1856cfe5cbc9_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_1856cfe5cbc9_35 .day 6, check_1856cfe5cbc9_35 .day 7, check_1856cfe5cbc9_35 .day 8, check_1856cfe5cbc9_35 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文
第五十三条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_1856cfe5cbc9_53 := reached 20220101
theorem rule_1856cfe5cbc9_53 (d : Nat) (h : check_1856cfe5cbc9_53 d) (later : Nat) (le : d ≤ later) :
    check_1856cfe5cbc9_53 later := reached_later h le
example : ¬ check_1856cfe5cbc9_53 20211231 ∧ check_1856cfe5cbc9_53 20220101 := by
  unfold check_1856cfe5cbc9_53 reached
  decide

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文
第六十四条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_f2dfcc3c08bb_64 := reached 20251201
theorem rule_f2dfcc3c08bb_64 (d : Nat) (h : check_f2dfcc3c08bb_64 d) (later : Nat) (le : d ≤ later) :
    check_f2dfcc3c08bb_64 later := reached_later h le
example : ¬ check_f2dfcc3c08bb_64 20251130 ∧ check_f2dfcc3c08bb_64 20251201 := by
  unfold check_f2dfcc3c08bb_64 reached
  decide

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文
第四十三条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_746700117999_43 := reached 20230801
theorem rule_746700117999_43 (d : Nat) (h : check_746700117999_43 d) (later : Nat) (le : d ≤ later) :
    check_746700117999_43 later := reached_later h le
example : ¬ check_746700117999_43 20230731 ∧ check_746700117999_43 20230801 := by
  unfold check_746700117999_43 reached
  decide

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文
第三十一条　各级人民政府、政府统计机构或者有关部门、单位的负责人有下列行为之一的，由任免机关或者监察机关依法给予处分，并由县级以上人民政府统计机构予以通报：
（一）自行修改统计资料、编造虚假统计数据的；
（二）要求统计机构、统计人员或者其他机构、人员伪造、篡改统计资料的；
（三）对依法履行职责或者拒绝、抵制统计违法行为的统计人员打击报复的；
（四）有《中华人民共和国统计法实施条例》第四十条规定，对本地方、本部门、本单位发生的严重统计违法行为失察情形的。
任一情形 · 「各级人民政府、政府统计机构或者有关部门、单位的负责人有下列行为之一的，由任免机关或者监察机关依法给予处分，并由县级以上人民政府统计机构予以通报：」
-/
def check_2072d20e77dd_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2072d20e77dd_31 (x1 x2 x3 x4 : Bool) :
    check_2072d20e77dd_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2072d20e77dd_31, and_assoc]
example : (check_2072d20e77dd_31 false false false false, check_2072d20e77dd_31 false false false true, check_2072d20e77dd_31 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文
第五十四条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_7f384622ee36_54 := reached 20221101
theorem rule_7f384622ee36_54 (d : Nat) (h : check_7f384622ee36_54 d) (later : Nat) (le : d ≤ later) :
    check_7f384622ee36_54 later := reached_later h le
example : ¬ check_7f384622ee36_54 20221031 ∧ check_7f384622ee36_54 20221101 := by
  unfold check_7f384622ee36_54 reached
  decide

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文
第二十三条　职工代表大会每届任期三年至五年，具体任期由职工代表大会根据本单位实际情况确定。遇特殊情况，职工代表大会可以提前或者延期换届，但延期期限不超过一年。
职工代表大会每年至少召开一次会议。
召开职工代表大会前，职工代表大会筹备机构或者工会委员会应当将会议筹备情况向同级党组织报告，并向上一级工会报备。职工代表大会闭会之日起七日内，工会委员会应当将会议有关情况向同级党组织、上一级工会报告。
日数余量 · 「七日内」
-/
def check_90463e8bf2b2_23 := remaining .day 7
theorem rule_90463e8bf2b2_23 (used : Nat) :
    (∃ r : Int, check_90463e8bf2b2_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_90463e8bf2b2_23 .day 6, check_90463e8bf2b2_23 .day 7, check_90463e8bf2b2_23 .day 8, check_90463e8bf2b2_23 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文
第三十八条　县级以上人民政府教育、科学技术、民政、人力资源和社会保障、文化和旅游、卫生健康、应急管理、国有资产监督管理、市场监督管理等有关部门及其工作人员违反本条例规定，有下列行为之一的，由所在单位或者上级主管部门责令改正，依法对直接负责的主管人员和直接责任人给予处分：
（一）拒不受理投诉的；
（二）未在法定期限内，对投诉内容调查核实的；
（三）其他滥用职权、玩忽职守、徇私舞弊的。
任一情形 · 「县级以上人民政府教育、科学技术、民政、人力资源和社会保障、文化和旅游、卫生健康、应急管理、国有资产监督管理、市场监督管理等有关部门及其工作人员违反本条例规定，有下列行为之一的，由所在单位或者上级主管部门责令改正，依法对直接负责的主管人员和直接责任人给予处分：」
-/
def check_90463e8bf2b2_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_90463e8bf2b2_38 (x1 x2 x3 : Bool) :
    check_90463e8bf2b2_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_90463e8bf2b2_38, and_assoc]
example : (check_90463e8bf2b2_38 false false false, check_90463e8bf2b2_38 false false true, check_90463e8bf2b2_38 true false false) =
    (false, true, true) := by decide

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文
第四十条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_90463e8bf2b2_40 := reached 20221201
theorem rule_90463e8bf2b2_40 (d : Nat) (h : check_90463e8bf2b2_40 d) (later : Nat) (le : d ≤ later) :
    check_90463e8bf2b2_40 later := reached_later h le
example : ¬ check_90463e8bf2b2_40 20221130 ∧ check_90463e8bf2b2_40 20221201 := by
  unfold check_90463e8bf2b2_40 reached
  decide

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文
第二十六条　违反本条例规定，在自然保护区进行砍伐、放牧、取土、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动的单位和个人，除可以依照有关法律、行政法规规定给予处罚的以外，由县级以上人民政府自然保护区行政主管部门或者自然保护区管理机构没收违法所得，责令停止违法行为，限期恢复原状或者采取其他补救措施；对自然保护区造成破坏的，可以处以三百元以上一万元以下罚款。
罚款区间 · 「三百元以上一万元以下罚款」
-/
def check_a20a495ffee9_26 := inBand 30000 1000000
theorem rule_a20a495ffee9_26 (fen : Nat) :
    check_a20a495ffee9_26 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 970000 :=
  offset_iff 30000 1000000 fen (by decide)
example : (check_a20a495ffee9_26 29999, check_a20a495ffee9_26 30000, check_a20a495ffee9_26 1000000, check_a20a495ffee9_26 1000001) =
    (false, true, true, false) := by decide

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文
第五十二条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_6a8723e49c97_52 := reached 20251201
theorem rule_6a8723e49c97_52 (d : Nat) (h : check_6a8723e49c97_52 d) (later : Nat) (le : d ≤ later) :
    check_6a8723e49c97_52 later := reached_later h le
example : ¬ check_6a8723e49c97_52 20251130 ∧ check_6a8723e49c97_52 20251201 := by
  unfold check_6a8723e49c97_52 reached
  decide

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文
第十五条　节能行政主管部门或者节能监察机构对用能单位有下列情形之一的，责令实施能源审计：
(一)未实现上年度节约能源目标的；
(二)对能源计量数据、统计数据弄虚作假的；
(三)超过能耗限额指标的；
(四)节约能源管理制度不健全、节约能源措施不落实的；
(五)其他严重违反节约能源规定的行为。
任一情形 · 「节能行政主管部门或者节能监察机构对用能单位有下列情形之一的，责令实施能源审计：」
-/
def check_458f84237c09_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_458f84237c09_15 (x1 x2 x3 x4 x5 : Bool) :
    check_458f84237c09_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_458f84237c09_15, and_assoc]
example : (check_458f84237c09_15 false false false false false, check_458f84237c09_15 false false false false true, check_458f84237c09_15 true false false false false) =
    (false, true, true) := by decide

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文
第三十条　用能单位阻碍或者拒绝接受节能监督检查的，由节能行政主管部门或者节能监察机构予以警告，责令限期改正；逾期不改正的，可处一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_458f84237c09_30 := inBand 1000000 2000000
theorem rule_458f84237c09_30 (fen : Nat) :
    check_458f84237c09_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_458f84237c09_30 999999, check_458f84237c09_30 1000000, check_458f84237c09_30 2000000, check_458f84237c09_30 2000001) =
    (false, true, true, false) := by decide

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文
第二十四条　违反本条例规定，有下列情形之一的，由政府法制工作机构依法纠正，并建议有行政处分权的机关追究有关责任人的行政责任：
（一）未取得行政执法机关主体资格进行执法活动的；
（二）未取得行政执法人员资格从事执法工作的；
（三）未建立和执行行政执法责任制的。
任一情形 · 「违反本条例规定，有下列情形之一的，由政府法制工作机构依法纠正，并建议有行政处分权的机关追究有关责任人的行政责任：」
-/
def check_36cd3de60d74_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_36cd3de60d74_24 (x1 x2 x3 : Bool) :
    check_36cd3de60d74_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_36cd3de60d74_24, and_assoc]
example : (check_36cd3de60d74_24 false false false, check_36cd3de60d74_24 false false true, check_36cd3de60d74_24 true false false) =
    (false, true, true) := by decide

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文
第二十七条　政府法制工作机构及行政执法监督人员在行政执法监督工作中有下列情形之一的，由有行政处分权的机关依法给予行政处分：
（一）不履行或者不正确履行行政执法监督职责的；
（二）违法行使行政执法监督职权的；
（三）利用行政执法监督工作谋取私利的；
（四）有其他失职渎职行为的。
任一情形 · 「政府法制工作机构及行政执法监督人员在行政执法监督工作中有下列情形之一的，由有行政处分权的机关依法给予行政处分：」
-/
def check_36cd3de60d74_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_36cd3de60d74_27 (x1 x2 x3 x4 : Bool) :
    check_36cd3de60d74_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_36cd3de60d74_27, and_assoc]
example : (check_36cd3de60d74_27 false false false false, check_36cd3de60d74_27 false false false true, check_36cd3de60d74_27 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e
原文
第七条　生产、经营活动中使用计量器具，不得有下列行为：
（一）破坏计量器具准确度；
（二）破坏计量器具的检定印、证标记；
（三）使用超过检定周期和经检定不合格的计量器具；
（四）利用计量器具弄虚作假，伪造数据；
（五）法律、行政法规和国家有关规定禁止的其他行为。
禁止行为 · 「生产、经营活动中使用计量器具，不得有下列行为：」
-/
def check_93924bd2c634_7 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_93924bd2c634_7 (x1 x2 x3 x4 x5 : Bool) :
    check_93924bd2c634_7 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_93924bd2c634_7, and_assoc]
example : (check_93924bd2c634_7 false false false false false, check_93924bd2c634_7 false false false false true, check_93924bd2c634_7 true false false false false) =
    (false, true, true) := by decide

/- 《甘肃省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e
原文
第二十条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_93924bd2c634_20 := reached 20220501
theorem rule_93924bd2c634_20 (d : Nat) (h : check_93924bd2c634_20 d) (later : Nat) (le : d ≤ later) :
    check_93924bd2c634_20 later := reached_later h le
example : ¬ check_93924bd2c634_20 20220430 ∧ check_93924bd2c634_20 20220501 := by
  unfold check_93924bd2c634_20 reached
  decide

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文
第十八条　禁止任何组织或者个人从事下列行为：
（一）组织、运送无合法有效证件的人员出入边境管理区；
（二）为无合法有效证件的人员出入边境管理区提供便利条件；
（三）在边境管理区内收留、雇佣、安置无合法有效证件的人员。
禁止行为 · 「禁止任何组织或者个人从事下列行为：」
-/
def check_1ee18854a5aa_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1ee18854a5aa_18 (x1 x2 x3 : Bool) :
    check_1ee18854a5aa_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1ee18854a5aa_18, and_assoc]
example : (check_1ee18854a5aa_18 false false false, check_1ee18854a5aa_18 false false true, check_1ee18854a5aa_18 true false false) =
    (false, true, true) := by decide

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文
第二十二条　违反本条例规定，有下列情形之一的，由公安边境管理部门给予行政处罚：
（一）违反第十六条第一款规定，未持本人合法有效证件出入边境管理区的，给予警告或者二百元以下罚款；
（二）违反第十八条规定的，处五百元以上一千元以下罚款；有违法所得的，没收违法所得；
（三）违反第二十一条第二款规定的，责令停止违法行为，没收违法所得；情节严重的，并处五百元以上一千元以下罚款。
任一情形 · 「违反本条例规定，有下列情形之一的，由公安边境管理部门给予行政处罚：」
-/
def check_1ee18854a5aa_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1ee18854a5aa_22 (x1 x2 x3 : Bool) :
    check_1ee18854a5aa_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1ee18854a5aa_22, and_assoc]
example : (check_1ee18854a5aa_22 false false false, check_1ee18854a5aa_22 false false true, check_1ee18854a5aa_22 true false false) =
    (false, true, true) := by decide

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文
第二十五条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_1ee18854a5aa_25 := reached 20230101
theorem rule_1ee18854a5aa_25 (d : Nat) (h : check_1ee18854a5aa_25 d) (later : Nat) (le : d ≤ later) :
    check_1ee18854a5aa_25 later := reached_later h le
example : ¬ check_1ee18854a5aa_25 20221231 ∧ check_1ee18854a5aa_25 20230101 := by
  unfold check_1ee18854a5aa_25 reached
  decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第四十一条　已经领取牌证的电动自行车、残疾人机动轮椅车有下列情形之一的，车辆所有人应当到公安机关交通管理部门办理相关手续：
（一）所有权发生转移的；
（二）补领号牌、行驶证的；
（三）车辆所有人的住所迁出登记地公安机关交通管理部门管辖区域的。
任一情形 · 「已经领取牌证的电动自行车、残疾人机动轮椅车有下列情形之一的，车辆所有人应当到公安机关交通管理部门办理相关手续：」
-/
def check_00d78b626194_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_00d78b626194_41 (x1 x2 x3 : Bool) :
    check_00d78b626194_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_00d78b626194_41, and_assoc]
example : (check_00d78b626194_41 false false false, check_00d78b626194_41 false false true, check_00d78b626194_41 true false false) =
    (false, true, true) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第七十一条　驾驶机动车有下列情形之一的，驾驶人应当让行：
（一）行经人行横道；
（二）通过未设交通信号灯的路口；
（三）经过泥泞或者积水道路；
（四）遇公共汽车驶入或者驶出公共汽车站点。
任一情形 · 「驾驶机动车有下列情形之一的，驾驶人应当让行：」
-/
def check_00d78b626194_71 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_00d78b626194_71 (x1 x2 x3 x4 : Bool) :
    check_00d78b626194_71 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_00d78b626194_71, and_assoc]
example : (check_00d78b626194_71 false false false false, check_00d78b626194_71 false false false true, check_00d78b626194_71 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第八十条　行人不得有下列行为：
（一）进入高速公路或者其他封闭的机动车专用道；
（二）在道路上使用滑板、旱冰鞋等滑行工具；
（三）在车行道内坐卧、停留、嬉闹；
（四）在车行道上发放广告、兜售物品；
（五）在车行道上赶骑牲畜；
（六）扒车、追车、强行拦车、抛物击车；
（七）跨越、倚坐道路隔离设施；
（八）实施其他妨碍道路交通安全的行为。
禁止行为 · 「行人不得有下列行为：」
-/
def check_00d78b626194_80 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_00d78b626194_80 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_00d78b626194_80 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_00d78b626194_80, and_assoc]
example : (check_00d78b626194_80 false false false false false false false false, check_00d78b626194_80 false false false false false false false true, check_00d78b626194_80 true false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第八十五条　自行协商处理交通事故的，当事人可以通过快速理赔平台、填写道路交通事故损害赔偿协议书，或者另行书面记录事故发生的时间、地点、对方当事人的姓名和联系方式、车辆号牌、机动车驾驶证号、保险凭证号、碰撞部位等内容，由当事人签字确认，作为保险理赔和处理交通事故的证据。
公安机关交通管理部门利用道路交通监控设备对交通事故现场进行抓拍的视频和照片，或者当事人自行拍摄的交通事故现场照片，可以作为保险理赔的证据。
自行协商处理的交通事故，一方当事人因另一方当事人利用虚假身份或者虚假信息填写道路交通事故损害赔偿协议书，导致无法获得赔偿而向公安机关交通管理部门报案的，应当提供道路交通事故现场照片、协议等证据。
适用快速理赔的，保险公司应当在五个工作日内履行赔付义务。
工作日数余量 · 「五个工作日内」
-/
def check_00d78b626194_85 := remaining .workday 5
theorem rule_00d78b626194_85 (used : Nat) :
    (∃ r : Int, check_00d78b626194_85 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_00d78b626194_85 .workday 4, check_00d78b626194_85 .workday 5, check_00d78b626194_85 .workday 6, check_00d78b626194_85 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第八十六条　有下列情形之一的，当事人可以直接申请保险公司理赔：
（一）当事人依法自行协商处理的交通事故；
（二）仅造成自身车辆损失的单方交通事故；
（三）车辆在道路以外通行时发生的事故。
任一情形 · 「有下列情形之一的，当事人可以直接申请保险公司理赔：」
-/
def check_00d78b626194_86 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_00d78b626194_86 (x1 x2 x3 : Bool) :
    check_00d78b626194_86 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_00d78b626194_86, and_assoc]
example : (check_00d78b626194_86 false false false, check_00d78b626194_86 false false true, check_00d78b626194_86 true false false) =
    (false, true, true) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第一百零七条　机动车驾驶人有下列行为之一的，处五十元罚款：
（一）不系安全带的；
（二）驾驶摩托车不戴安全头盔的；
（三）驾驶摩托车不按规定载人的；
（四）在禁止鸣喇叭的区域或者路段鸣喇叭的；
（五）不避让正在作业的道路养护车、工程作业车的。
任一情形 · 「机动车驾驶人有下列行为之一的，处五十元罚款：」
-/
def check_00d78b626194_107 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_00d78b626194_107 (x1 x2 x3 x4 x5 : Bool) :
    check_00d78b626194_107 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_00d78b626194_107, and_assoc]
example : (check_00d78b626194_107 false false false false false, check_00d78b626194_107 false false false false true, check_00d78b626194_107 true false false false false) =
    (false, true, true) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第一百一十条　在高速公路上，机动车驾驶人有下列行为之一的，处一百元罚款：
（一）驾驶设计最高时速低于七十公里的机动车进入高速公路的；
（二）驾驶拖拉机进入高速公路的；
（三）在高速公路路肩行驶或者不按规定在高速公路应急车道行驶的；
（四）机动车从匝道进入、驶离高速公路时，不按规定使用灯光，或者妨碍已在高速公路内的机动车正常行驶的；
（五）未减速通过施工作业路段的；
（六）两轮摩托车载人的；
（七）载货汽车车厢内载人的。
任一情形 · 「在高速公路上，机动车驾驶人有下列行为之一的，处一百元罚款：」
-/
def check_00d78b626194_110 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_00d78b626194_110 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_00d78b626194_110 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_00d78b626194_110, and_assoc]
example : (check_00d78b626194_110 false false false false false false false, check_00d78b626194_110 false false false false false false true, check_00d78b626194_110 true false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第一百一十一条　在高速公路上，机动车驾驶人有下列行为之一的，处二百元罚款：
（一）不系安全带的；
（二）不按规定超车、停车的；
（三）长时间占用左侧车道或者骑、轧车行道分界线的；
（四）不按规定与同车道前车保持安全距离的；
（五）遇有低能见度气象条件时，不按规定行驶的；
（六）倒车、逆行、穿越中央分隔带掉头的；
（七）正常情况下行驶速度低于规定最低时速百分之二十以上的；
（八）车辆发生故障或者交通事故后，不按规定使用危险报警闪光灯、设置警告标志的；
（九）违反规定拖曳故障车、肇事车的；
（十）试车或者学习驾驶机动车的。
任一情形 · 「在高速公路上，机动车驾驶人有下列行为之一的，处二百元罚款：」
-/
def check_00d78b626194_111 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_00d78b626194_111 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_00d78b626194_111 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_00d78b626194_111, and_assoc]
example : (check_00d78b626194_111 false false false false false false false false false false, check_00d78b626194_111 false false false false false false false false false true, check_00d78b626194_111 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第一百一十二条　有下列行为之一的，处五百元罚款：
（一）改变机动车型号、发动机号、车架号或者车辆识别代号的；
（二）以隐瞒、欺骗手段补领机动车驾驶证的；
（三）违反交通管制规定强行通行，不听劝阻的。
任一情形 · 「有下列行为之一的，处五百元罚款：」
-/
def check_00d78b626194_112 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_00d78b626194_112 (x1 x2 x3 : Bool) :
    check_00d78b626194_112 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_00d78b626194_112, and_assoc]
example : (check_00d78b626194_112 false false false, check_00d78b626194_112 false false true, check_00d78b626194_112 true false false) =
    (false, true, true) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第一百一十三条　有下列行为之一的，处一千元罚款：
（一）驾驶非机动车造成交通事故后逃逸，尚不构成犯罪的；
（二）非法安装警报器或者标志灯具的。
任一情形 · 「有下列行为之一的，处一千元罚款：」
-/
def check_00d78b626194_113 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_00d78b626194_113 (x1 x2 : Bool) :
    check_00d78b626194_113 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_00d78b626194_113]
example : (check_00d78b626194_113 false false, check_00d78b626194_113 false true, check_00d78b626194_113 true false) =
    (false, true, true) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第一百一十四条　有下列行为之一的，处二千元罚款：
（一）驾驶拼装的机动车或者已达报废标准的车辆上道路行驶的；
（二）非法拦截、扣留机动车辆，造成交通严重阻塞或者较大财产损失的；
（三）强迫机动车驾驶人违反道路交通安全法律、法规和机动车安全驾驶要求驾驶机动车，造成交通事故，尚不构成犯罪的；
（四）驾驶机动车造成交通事故后逃逸，尚不构成犯罪的；
（五）故意损毁、移动、涂改交通设施，造成危害后果，尚不构成犯罪的。
任一情形 · 「有下列行为之一的，处二千元罚款：」
-/
def check_00d78b626194_114 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_00d78b626194_114 (x1 x2 x3 x4 x5 : Bool) :
    check_00d78b626194_114 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_00d78b626194_114, and_assoc]
example : (check_00d78b626194_114 false false false false false, check_00d78b626194_114 false false false false true, check_00d78b626194_114 true false false false false) =
    (false, true, true) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第一百二十五条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_00d78b626194_125 := reached 20200501
theorem rule_00d78b626194_125 (d : Nat) (h : check_00d78b626194_125 d) (later : Nat) (le : d ≤ later) :
    check_00d78b626194_125 later := reached_later h le
example : ¬ check_00d78b626194_125 20200430 ∧ check_00d78b626194_125 20200501 := by
  unfold check_00d78b626194_125 reached
  decide

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文
第十九条　班车客运、包车客运和旅游客运经营者应当在取得道路运输经营许可证后一百八十日内投入经营。无正当理由未投入运营或者运营后连续停运一百八十日以上的，视为自动终止经营。客运经营者终止经营，应当在终止经营后十日内，将相关的《道路运输经营许可证》和《道路运输证》、客运标志牌交回原发放机关。
日数余量 · 「一百八十日内」
-/
def check_1e792596ecdc_19 := remaining .day 180
theorem rule_1e792596ecdc_19 (used : Nat) :
    (∃ r : Int, check_1e792596ecdc_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 180 :=
  remaining_iff .day 180 used
example : (check_1e792596ecdc_19 .day 179, check_1e792596ecdc_19 .day 180, check_1e792596ecdc_19 .day 181, check_1e792596ecdc_19 .workday 180) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文
第二十七条　从事公共汽（电）车客运经营的，应当向所在地县级人民政府交通运输主管部门提出申请。经营区域跨县（区）的，应当向经营者所在地市（州）人民政府交通运输主管部门提出申请。
申请人应当符合下列条件：
（一）具有企业法人营业执照；
（二）具有符合运营线路要求的运营车辆，或者提供保证符合国家有关标准和规定车辆的承诺书；
（三）具有合理可行、符合安全运营要求的线路运营方案；
（四）具有健全的经营服务管理制度、安全生产管理制度和服务质量保障制度；
（五）具有相应的管理人员和与运营业务相适应的从业人员；
（六）法律法规规定的其他条件。
全部条件 · 「申请人应当符合下列条件：」
-/
def check_1e792596ecdc_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_1e792596ecdc_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1e792596ecdc_27 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_1e792596ecdc_27, and_assoc]
example : (check_1e792596ecdc_27 true true true true true true, check_1e792596ecdc_27 true true true true true false, check_1e792596ecdc_27 false true true true true true) =
    (true, false, false) := by decide

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文
第六十一条　县级以上人民政府交通运输主管部门及其综合行政执法机构应当建立违法经营投诉举报受理制度，公开举报电话号码、通信地址或者电子邮件信箱，对投诉举报应当在七个工作日内做出答复和处理。
工作日数余量 · 「七个工作日内」
-/
def check_1e792596ecdc_61 := remaining .workday 7
theorem rule_1e792596ecdc_61 (used : Nat) :
    (∃ r : Int, check_1e792596ecdc_61 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_1e792596ecdc_61 .workday 6, check_1e792596ecdc_61 .workday 7, check_1e792596ecdc_61 .workday 8, check_1e792596ecdc_61 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文
第六十二条　未经许可擅自从事道路运输经营的，由县级以上交通运输综合行政执法机构责令停止经营；有违法所得的，没收违法所得，处违法所得二倍以上十倍以下罚款；没有违法所得或者违法所得不足二万元的，处三万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
未经许可擅自从事道路运输站（场）经营、机动车驾驶员培训经营的，由县级以上交通运输综合行政执法机构责令停止经营；有违法所得的，没收违法所得，处违法所得二倍以上十倍以下罚款；没有违法所得或者违法所得不足一万元的，处二万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_1e792596ecdc_62 := inBand 3000000 10000000
theorem rule_1e792596ecdc_62 (fen : Nat) :
    check_1e792596ecdc_62 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_1e792596ecdc_62 2999999, check_1e792596ecdc_62 3000000, check_1e792596ecdc_62 10000000, check_1e792596ecdc_62 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文
第六十四条　未取得经营许可，擅自从事或者变相从事网络预约出租汽车经营活动的，由县级以上交通运输综合行政执法机构责令改正，予以警告，并处一万元以上三万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_1e792596ecdc_64 := inBand 1000000 3000000
theorem rule_1e792596ecdc_64 (fen : Nat) :
    check_1e792596ecdc_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_1e792596ecdc_64 999999, check_1e792596ecdc_64 1000000, check_1e792596ecdc_64 3000000, check_1e792596ecdc_64 3000001) =
    (false, true, true, false) := by decide

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文
第六十九条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_1e792596ecdc_69 := reached 20220501
theorem rule_1e792596ecdc_69 (d : Nat) (h : check_1e792596ecdc_69 d) (later : Nat) (le : d ≤ later) :
    check_1e792596ecdc_69 later := reached_later h le
example : ¬ check_1e792596ecdc_69 20220430 ∧ check_1e792596ecdc_69 20220501 := by
  unfold check_1e792596ecdc_69 reached
  decide

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文
第二十九条　具备通邮条件的住宅或者单位，邮政企业应当自住户和单位办理邮件投递手续之日起十五个工作日内通邮。
尚不具备通邮条件的地段、单位或者个人的邮件、报刊，投交双方可商定投交点，也可设立邮件代投点，统一接收邮件。未设置收发室的居民小区、未设置信报（包）箱或者信报（包）箱不能使用的城镇居民楼房，社区委员会或者其物业服务人应当为邮政企业投递服务提供必要协助或者代收服务。
工作日数余量 · 「自住户和单位办理邮件投递手续之日起十五个工作日内」
-/
def check_8bdce6e75612_29 := remaining .workday 15
theorem rule_8bdce6e75612_29 (used : Nat) :
    (∃ r : Int, check_8bdce6e75612_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_8bdce6e75612_29 .workday 14, check_8bdce6e75612_29 .workday 15, check_8bdce6e75612_29 .workday 16, check_8bdce6e75612_29 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文
第三十一条　邮政企业及其从业人员不得有下列行为：
（一）泄露国家秘密；
（二）违反国家规定，不执行收寄验视制度、不进行实名收寄、收寄禁止寄递或者限制寄递的物品；
（三）擅自变更邮政普遍服务标准或者增加收费项目，强迫、误导用户使用高资费邮政业务或者搭售商品；
（四）无故拒绝、拖延、中断邮政服务；
（五）违法向他人提供用户使用邮政服务的信息；
（六）私拆、隐匿、毁弃、盗窃邮件，贪污、冒领用户款物；
（七）出租、出借带有邮政专用标志的车辆或者利用带有邮政专用标志的车辆从事邮件运递以外的活动；
（八）法律、行政法规禁止的其他行为。
禁止行为 · 「邮政企业及其从业人员不得有下列行为：」
-/
def check_8bdce6e75612_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_8bdce6e75612_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_8bdce6e75612_31 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_8bdce6e75612_31, and_assoc]
example : (check_8bdce6e75612_31 false false false false false false false false, check_8bdce6e75612_31 false false false false false false false true, check_8bdce6e75612_31 true false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文
第三十九条　快递企业及其从业人员不得有下列行为：
（一）泄露国家秘密；
（二）违反国家规定，不执行收寄验视制度、不进行实名收寄、收寄禁止寄递或者限制寄递的物品；
（三）相互串通操纵市场价格，或者无正当理由以低于成本价格提供快递服务，损害其他快递企业或者用户的合法权益；
（四）冒用他人名称、品牌、商标标识和企业标识，扰乱市场经营秩序；
（五）伙同电子商务经营者虚构交易，误导用户消费；
（六）隐匿、毁弃、私拆、暴力分拣快件；
（七）故意积压、截留、延误快件或者无故拒绝、拖延、中断寄递服务；
（八）违法向他人提供用户使用快递业务的信息；
（九）寄递国家机关公文；
（十）法律、行政法规禁止的其他行为。
禁止行为 · 「快递企业及其从业人员不得有下列行为：」
-/
def check_8bdce6e75612_39 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_8bdce6e75612_39 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_8bdce6e75612_39 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_8bdce6e75612_39, and_assoc]
example : (check_8bdce6e75612_39 false false false false false false false false false false, check_8bdce6e75612_39 false false false false false false false false false true, check_8bdce6e75612_39 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文
第五十三条　邮政管理部门应当加强对邮政普遍服务、特殊服务、快递服务的监督管理，及时受理用户的申诉、举报，依法查处违反邮政法律法规的行为，并及时向社会通告本辖区用户申诉处理等有关邮政业服务质量情况。
邮政企业、快递企业对邮政管理部门交办的用户申诉应当在十日内处置完毕，并向邮政管理部门报告。
日数余量 · 「十日内」
-/
def check_8bdce6e75612_53 := remaining .day 10
theorem rule_8bdce6e75612_53 (used : Nat) :
    (∃ r : Int, check_8bdce6e75612_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8bdce6e75612_53 .day 9, check_8bdce6e75612_53 .day 10, check_8bdce6e75612_53 .day 11, check_8bdce6e75612_53 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文
第六十条　违反本条例规定，邮政企业、快递企业使用包装物不符合国家规定或者使用有毒物质作为填充材料，由邮政管理部门责令限期改正；逾期未改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_8bdce6e75612_60 := inBand 500000 1000000
theorem rule_8bdce6e75612_60 (fen : Nat) :
    check_8bdce6e75612_60 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_8bdce6e75612_60 499999, check_8bdce6e75612_60 500000, check_8bdce6e75612_60 1000000, check_8bdce6e75612_60 1000001) =
    (false, true, true, false) := by decide

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文
第六十三条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_8bdce6e75612_63 := reached 20230101
theorem rule_8bdce6e75612_63 (d : Nat) (h : check_8bdce6e75612_63 d) (later : Nat) (le : d ≤ later) :
    check_8bdce6e75612_63 later := reached_later h le
example : ¬ check_8bdce6e75612_63 20221231 ∧ check_8bdce6e75612_63 20230101 := by
  unfold check_8bdce6e75612_63 reached
  decide

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文
第三十条　将不符合本条例规定条件的长城段落辟为参观游览区，应当由省人民政府文物主管部门给予处罚的，由省人民政府文物主管部门依法取缔，没收违法所得；造成长城损坏的，处五万元以上五十万元以下的罚款。
将长城段落辟为参观游览区未按照本条例规定备案，应当由省人民政府文物主管部门给予处罚的，由省人民政府文物主管部门责令限期改正，逾期不改正的，依照前款规定处罚。
在参观游览区内设置的服务项目不符合长城保护总体规划和全省长城保护规划要求的，由长城所在地县（市、区）或者嘉峪关市人民政府文物主管部门责令改正，没收违法所得。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_3652e865cf0c_30 := inBand 5000000 50000000
theorem rule_3652e865cf0c_30 (fen : Nat) :
    check_3652e865cf0c_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_3652e865cf0c_30 4999999, check_3652e865cf0c_30 5000000, check_3652e865cf0c_30 50000000, check_3652e865cf0c_30 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
