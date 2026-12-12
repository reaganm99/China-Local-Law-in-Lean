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

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文
第四十五条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_d74f3835b931_45 := reached 20220101
theorem rule_d74f3835b931_45 (d : Nat) (h : check_d74f3835b931_45 d) (later : Nat) (le : d ≤ later) :
    check_d74f3835b931_45 later := reached_later h le
example : ¬ check_d74f3835b931_45 20211231 ∧ check_d74f3835b931_45 20220101 := by
  unfold check_d74f3835b931_45 reached
  decide

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文
第十七条　任何单位和个人进入"福建土楼"核心区，应当遵守有关规定，维护公共秩序和环境卫生，不得破坏"福建土楼"的景观风貌、危及"福建土楼"安全。
"福建土楼"核心区内禁止下列行为：
(一)采矿、采石、采砂，修建坟墓、垃圾处理场；
(二)存储易燃、易爆、腐蚀性等危险物品；
(三)在"福建土楼"及其标志、保护设施上张贴、涂写、刻划，或者移动、拆除"福建土楼"标志、保护设施；
(四)设置户外广告设施、修建人造景点；
(五)法律、法规禁止的其他行为。
禁止行为 · 「"福建土楼"核心区内禁止下列行为：」
-/
def check_1a48c0d79d73_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1a48c0d79d73_17 (x1 x2 x3 x4 x5 : Bool) :
    check_1a48c0d79d73_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1a48c0d79d73_17, and_assoc]
example : (check_1a48c0d79d73_17 false false false false false, check_1a48c0d79d73_17 false false false false true, check_1a48c0d79d73_17 true false false false false) =
    (false, true, true) := by decide

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文
第三十条　有下列行为之一，由"福建土楼"所在地县级以上地方人民政府文物行政主管部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款；构成犯罪的，依法追究刑事责任：
(一)未经文物行政主管部门同意、城乡建设规划部门批准，在核心区、缓冲区内进行工程建设的；
(二)设计、施工、监理单位未取得文物保护工程资质证书，擅自从事修缮的。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_1a48c0d79d73_30 := inBand 5000000 50000000
theorem rule_1a48c0d79d73_30 (fen : Nat) :
    check_1a48c0d79d73_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_1a48c0d79d73_30 4999999, check_1a48c0d79d73_30 5000000, check_1a48c0d79d73_30 50000000, check_1a48c0d79d73_30 50000001) =
    (false, true, true, false) := by decide

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文
第三十七条　认定专利侵权成立的行政处理决定或者民事判决生效后，侵权人就同一专利权再次作出相同类型的侵权行为，专利权人或者利害关系人请求处理的，管理专利工作的部门可以直接作出责令立即停止侵权行为的处理决定，没收违法所得，并处以违法所得一倍以上五倍以下的罚款；没有违法所得的，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_cb3d125c8f0f_37 := inBand 1000000 5000000
theorem rule_cb3d125c8f0f_37 (fen : Nat) :
    check_cb3d125c8f0f_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cb3d125c8f0f_37 999999, check_cb3d125c8f0f_37 1000000, check_cb3d125c8f0f_37 5000000, check_cb3d125c8f0f_37 5000001) =
    (false, true, true, false) := by decide

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文
第三十八条　违反本条例第二十三条第二款规定，未依法取得专利代理执业资质或者资格，以营利为目的从事专利代理服务的，由管理专利工作的部门责令改正，没收违法所得，并处以违法所得一倍以上五倍以下的罚款；没有违法所得的，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_cb3d125c8f0f_38 := inBand 1000000 5000000
theorem rule_cb3d125c8f0f_38 (fen : Nat) :
    check_cb3d125c8f0f_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cb3d125c8f0f_38 999999, check_cb3d125c8f0f_38 1000000, check_cb3d125c8f0f_38 5000000, check_cb3d125c8f0f_38 5000001) =
    (false, true, true, false) := by decide

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文
第三十九条　违反本条例第二十三条第三款规定，出具虚假检索、评估报告或者在专利申请公布或者公告之前泄露发明创造内容的，由管理专利工作的部门没收违法所得，并处以五千元以上三万元以下的罚款；情节严重的，责令停业整顿。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_cb3d125c8f0f_39 := inBand 500000 3000000
theorem rule_cb3d125c8f0f_39 (fen : Nat) :
    check_cb3d125c8f0f_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_cb3d125c8f0f_39 499999, check_cb3d125c8f0f_39 500000, check_cb3d125c8f0f_39 3000000, check_cb3d125c8f0f_39 3000001) =
    (false, true, true, false) := by decide

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文
第四十条　违反本条例第二十五条规定，假冒专利的，除依法承担民事责任或者行政责任外，管理专利工作的部门可以将违法事实在新闻媒体上予以公告；为假冒专利或者非法实施他人专利的行为提供便利条件的，由管理专利工作的部门没收违法所得，并责令限期改正；逾期不改的，处以五千元以上三万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_cb3d125c8f0f_40 := inBand 500000 3000000
theorem rule_cb3d125c8f0f_40 (fen : Nat) :
    check_cb3d125c8f0f_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_cb3d125c8f0f_40 499999, check_cb3d125c8f0f_40 500000, check_cb3d125c8f0f_40 3000000, check_cb3d125c8f0f_40 3000001) =
    (false, true, true, false) := by decide

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文
第四十一条　违反本条例第三十条规定，有关单位或者个人拒不提供或者隐瞒、转移、销毁与案件有关的合同、发票、账簿以及其他有关资料或者转移、销毁被查封扣押的物品，由管理专利工作的部门对有关单位或者个人处以五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_cb3d125c8f0f_41 := inBand 500000 5000000
theorem rule_cb3d125c8f0f_41 (fen : Nat) :
    check_cb3d125c8f0f_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_cb3d125c8f0f_41 499999, check_cb3d125c8f0f_41 500000, check_cb3d125c8f0f_41 5000000, check_cb3d125c8f0f_41 5000001) =
    (false, true, true, false) := by decide

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文
第六十四条　任何组织和个人违反本条例规定，有下列情形之一的，由县级以上地方人民政府相关行政管理部门依法进行处理：
（一）侵占、破坏学校的校园、校舍、场地、设施的；
（二）违反规定强制教师、学生参加各种非教育教学活动、捐款捐物、订阅书报刊物的；
（三）其他干扰学校正常教育教学秩序的。
任一情形 · 「任何组织和个人违反本条例规定，有下列情形之一的，由县级以上地方人民政府相关行政管理部门依法进行处理：」
-/
def check_6d460a97e7f6_64 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6d460a97e7f6_64 (x1 x2 x3 : Bool) :
    check_6d460a97e7f6_64 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6d460a97e7f6_64, and_assoc]
example : (check_6d460a97e7f6_64 false false false, check_6d460a97e7f6_64 false false true, check_6d460a97e7f6_64 true false false) =
    (false, true, true) := by decide

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文
第六十九条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_08a28d5b3716_69 := reached 20211201
theorem rule_08a28d5b3716_69 (d : Nat) (h : check_08a28d5b3716_69 d) (later : Nat) (le : d ≤ later) :
    check_08a28d5b3716_69 later := reached_later h le
example : ¬ check_08a28d5b3716_69 20211130 ∧ check_08a28d5b3716_69 20211201 := by
  unfold check_08a28d5b3716_69 reached
  decide

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文
第七条　对申请调解的人事争议，人事争议调解委员会应当自收到申请之日起三日内予以受理并成立调解小组。调解小组一般不少于三名调解工作人员。简单的人事争议，人事争议调解委员会也可以指定一名调解工作人员处理。
调解小组调解期限为三十日，自收到申请之日起计算。
日数余量 · 「自收到申请之日起三日内」
-/
def check_5182caef76ce_7 := remaining .day 3
theorem rule_5182caef76ce_7 (used : Nat) :
    (∃ r : Int, check_5182caef76ce_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_5182caef76ce_7 .day 2, check_5182caef76ce_7 .day 3, check_5182caef76ce_7 .day 4, check_5182caef76ce_7 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文
第十五条　当事人申请人事争议仲裁，应当自人事争议发生之日起六十日内向人事争议仲裁委员会提出书面申请，并按照被申请人人数递交副本。当事人因不可抗力或者有其他正当理由超过规定的申请仲裁时效的，仲裁委员会应当受理。
申请书应当载明下列事项：
（一）申请人、被申请人基本情况；
（二）仲裁请求和所根据的事实、理由；
（三）证据和证据来源、证人姓名和住所。
日数余量 · 「自人事争议发生之日起六十日内」
-/
def check_5182caef76ce_15 := remaining .day 60
theorem rule_5182caef76ce_15 (used : Nat) :
    (∃ r : Int, check_5182caef76ce_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_5182caef76ce_15 .day 59, check_5182caef76ce_15 .day 60, check_5182caef76ce_15 .day 61, check_5182caef76ce_15 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文
第十七条　人事争议仲裁委员会应当自收到仲裁申请之日起七日内依法作出受理或者不予受理的决定。决定受理的，应当自作出决定之日起七日内书面通知申请人，将仲裁申请书副本送达被申请人，并组成仲裁庭或者指定仲裁员；决定不予受理的，应当自作出决定之日起七日内书面通知申请人，并说明不予受理的理由。
日数余量 · 「自收到仲裁申请之日起七日内」
-/
def check_5182caef76ce_17 := remaining .day 7
theorem rule_5182caef76ce_17 (used : Nat) :
    (∃ r : Int, check_5182caef76ce_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_5182caef76ce_17 .day 6, check_5182caef76ce_17 .day 7, check_5182caef76ce_17 .day 8, check_5182caef76ce_17 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文
第十八条　被申请人应当自收到申请书副本之日起十五日内提交答辩书。
被申请人提交答辩书的，人事争议仲裁委员会应当自收到答辩书之日起七日内将答辩书副本送达申请人。被申请人未提交答辩书的，不影响人事争议仲裁委员会审理。
日数余量 · 「自收到申请书副本之日起十五日内」
-/
def check_5182caef76ce_18 := remaining .day 15
theorem rule_5182caef76ce_18 (used : Nat) :
    (∃ r : Int, check_5182caef76ce_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5182caef76ce_18 .day 14, check_5182caef76ce_18 .day 15, check_5182caef76ce_18 .day 16, check_5182caef76ce_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文
第二十条　有下列情形之一的，仲裁员应当自行申请回避，当事人或者其代理人有权申请其回避：
（一）是本案的当事人或者当事人、代理人近亲属的；
（二）与本案有利害关系的；
（三）与本案当事人、代理人有其他关系，可能影响公正裁决的。
当事人或者其代理人以口头或者书面形式提出回避申请的，应当在首次开庭前提出并说明理由。回避事由在首次开庭后知道的，可以在最后一次开庭终结前提出并说明理由。
人事争议仲裁委员会对回避申请，应当在申请提出之日起五日内作出决定，并以口头或者书面形式通知当事人或者其代理人和相关的仲裁员。
日数余量 · 「五日内」
-/
def check_5182caef76ce_20 := remaining .day 5
theorem rule_5182caef76ce_20 (used : Nat) :
    (∃ r : Int, check_5182caef76ce_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_5182caef76ce_20 .day 4, check_5182caef76ce_20 .day 5, check_5182caef76ce_20 .day 6, check_5182caef76ce_20 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文
第二十四条　仲裁庭裁决人事争议案件，实行少数服从多数的原则，不同意见必须如实记录。
仲裁庭对重大或者疑难的人事争议案件的处理，可以提交人事争议仲裁委员会讨论决定；人事争议仲裁委员会的决定，仲裁庭必须执行。
仲裁庭应当在作出裁决之日起十日内制作裁决书，并送达双方当事人。裁决书应当写明仲裁请求、争议事实、裁决理由、裁决结果和裁决日期。
日数余量 · 「十日内」
-/
def check_5182caef76ce_24 := remaining .day 10
theorem rule_5182caef76ce_24 (used : Nat) :
    (∃ r : Int, check_5182caef76ce_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5182caef76ce_24 .day 9, check_5182caef76ce_24 .day 10, check_5182caef76ce_24 .day 11, check_5182caef76ce_24 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文
第二十六条　当事人对仲裁裁决不服的，自收到裁决书之日起十五日内，可以就争议事项向人民法院提起诉讼；期满不起诉的，裁决书即发生法律效力。
当事人对发生法律效力的调解书或者裁决书，必须依照规定的期限履行；一方当事人逾期不履行的，另一方当事人可以申请人民法院执行。
日数余量 · 「自收到裁决书之日起十五日内」
-/
def check_5182caef76ce_26 := remaining .day 15
theorem rule_5182caef76ce_26 (used : Nat) :
    (∃ r : Int, check_5182caef76ce_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5182caef76ce_26 .day 14, check_5182caef76ce_26 .day 15, check_5182caef76ce_26 .day 16, check_5182caef76ce_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文
第三十五条　试验检测机构设立的工地试验室应当配备相应的工地试验检测人员和仪器设备，并在经建设单位确认后十个工作日内报县级以上地方人民政府交通运输主管部门备案。
工地试验室应当在试验检测机构授权的专业和项目参数范围内开展试验检测工作，试验检测项目、参数或者试验检测人员变更的，应当经建设单位同意。
工作日数余量 · 「十个工作日内」
-/
def check_88fe87251209_35 := remaining .workday 10
theorem rule_88fe87251209_35 (used : Nat) :
    (∃ r : Int, check_88fe87251209_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_88fe87251209_35 .workday 9, check_88fe87251209_35 .workday 10, check_88fe87251209_35 .workday 11, check_88fe87251209_35 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文
第四十四条　建设单位违反本条例规定，有下列情形之一的，由县级以上地方人民政府交通运输主管部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款：
（一）未按照规定设置质量安全管理部门或者未配备专职质量安全管理人员的；
（二）未按照规定组织开展对设计阶段安全风险评估的评审或者施工安全总体风险评估的；
（三）未对施工单位的安全生产条件进行审查的；
（四）未采取有效措施督促施工、监理、试验检测等从业单位项目主要负责人到岗履职的；
（五）对项目存在的质量安全问题，未督促有关单位及时整改的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_88fe87251209_44 := inBand 1000000 3000000
theorem rule_88fe87251209_44 (fen : Nat) :
    check_88fe87251209_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_88fe87251209_44 999999, check_88fe87251209_44 1000000, check_88fe87251209_44 3000000, check_88fe87251209_44 3000001) =
    (false, true, true, false) := by decide

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文
第四十五条　勘察、设计单位违反本条例规定，有下列情形之一的，由县级以上地方人民政府交通运输主管部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款：
（一）未按照有关规定开展安全风险评估的；
（二）未在工程施工前，向建设、监理和施工等单位进行施工图纸技术交底的；
（三）未按照规定要求在施工现场设立代表处或者派驻代表的。
勘察、设计单位违反本条例规定，擅自修改经审批的勘察、设计文件的，由县级以上地方人民政府交通运输主管部门责令限期改正，处三万元以上十万元以下罚款；情节严重的，处十万元以上三十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_88fe87251209_45 := inBand 1000000 3000000
theorem rule_88fe87251209_45 (fen : Nat) :
    check_88fe87251209_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_88fe87251209_45 999999, check_88fe87251209_45 1000000, check_88fe87251209_45 3000000, check_88fe87251209_45 3000001) =
    (false, true, true, false) := by decide

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文
第四十六条　施工单位违反本条例规定，有下列情形之一的，由县级以上地方人民政府交通运输主管部门责令限期改正；逾期未改正的，处三万元以上十万元以下罚款；情节严重的，处十万元以上三十万元以下罚款：
（一）实行监理的交通建设工程，其工程开工未经监理单位同意的；
（二）上道工序未经监理人员签字确认，即进行下一道工序施工的；
（三）隐蔽工程在隐蔽前，施工单位自检后未经监理单位检查验收的；
（四）对隐蔽工程、返工可能造成较大损失的工程以及地质条件、结构复杂的工程重点部位，未采用信息化手段记录施工过程并建档保存的；
（五）未按照有关规定开展施工安全专项风险评估的；
（六）未按照施工组织设计、专项施工方案进行施工的。
施工单位违反本条例规定，未按照交通建设工程设计文件、技术标准以及其他有关规定进行施工，或者擅自修改工程设计的，责令限期改正，处工程合同价款百分之二以上百分之四以下罚款。
前款所称工程合同价款根据违法行为直接涉及或者可能影响的分项工程、分部工程、单位工程或者标的合同段工程的范围确定，具体办法由省人民政府交通运输主管部门规定。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_88fe87251209_46 := inBand 3000000 10000000
theorem rule_88fe87251209_46 (fen : Nat) :
    check_88fe87251209_46 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_88fe87251209_46 2999999, check_88fe87251209_46 3000000, check_88fe87251209_46 10000000, check_88fe87251209_46 10000001) =
    (false, true, true, false) := by decide

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文
第四十七条　监理单位违反本条例规定，有下列情形之一的，由县级以上地方人民政府交通运输主管部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款：
（一）聘用已在其他监理单位执业的监理人员的；
（二）未经建设单位同意擅自变更监理人员的；
（三）未按照规定采取旁站、巡视、抽检等形式实施监理的；
（四）未及时、真实、完整地做好监理记录的；
（五）分项工程、分部工程、单位工程以及隐蔽工程完工后未及时验收且进入下一道工序的；
（六）未对安全生产费用使用情况进行监理的。
监理人员违反本条例规定，同时在两家以上监理单位执业的，由县级以上地方人民政府交通运输主管部门责令限期改正；逾期未改正的，给予警告，并处五千元以上二万元以下罚款。
监理人员将不合格的建设工程、建筑材料、建筑构配件和设备按照合格签字或者存在其他弄虚作假行为的，由县级以上地方人民政府交通运输主管部门责令改正，给予警告，并处三万元以上十万元以下罚款；情节严重的，依法吊销执业资格证书。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_88fe87251209_47 := inBand 1000000 3000000
theorem rule_88fe87251209_47 (fen : Nat) :
    check_88fe87251209_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_88fe87251209_47 999999, check_88fe87251209_47 1000000, check_88fe87251209_47 3000000, check_88fe87251209_47 3000001) =
    (false, true, true, false) := by decide

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文
第四十八条　试验检测机构篡改、伪造试验检测数据或者报告的，由县级以上地方人民政府交通运输主管部门责令限期改正，处五万元以上十万元以下罚款；情节严重的，依法吊销其试验检测等级证书，对具有执业资格的直接责任人员，依法吊销其资格证书。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_88fe87251209_48 := inBand 5000000 10000000
theorem rule_88fe87251209_48 (fen : Nat) :
    check_88fe87251209_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_88fe87251209_48 4999999, check_88fe87251209_48 5000000, check_88fe87251209_48 10000000, check_88fe87251209_48 10000001) =
    (false, true, true, false) := by decide

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文
第四十九条　试验检测机构违反本条例规定，有下列情形之一的，由县级以上地方人民政府交通运输主管部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款：
（一）在工程项目的同一合同段同时接受建设、监理、施工等多方对同一试验检测项目的委托的；
（二）开展的检验检测项目和参数超过其等级证书注明的专业、类别、等级和项目范围的；
（三）未经建设单位同意擅自变更工地试验室试验检测项目、参数或者试验检测人员的；
（四）聘用已在其他试验检测机构执业的试验检测人员的。
试验检测人员违反本条例规定，同时在两家以上试验检测机构执业的，由县级以上地方人民政府交通运输主管部门责令限期改正；逾期未改正的，给予警告，并处五千元以上二万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_88fe87251209_49 := inBand 1000000 3000000
theorem rule_88fe87251209_49 (fen : Nat) :
    check_88fe87251209_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_88fe87251209_49 999999, check_88fe87251209_49 1000000, check_88fe87251209_49 3000000, check_88fe87251209_49 3000001) =
    (false, true, true, false) := by decide

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文
第五十二条　县级以上地方人民政府交通运输主管部门及其工作人员违反本条例规定，有下列情形之一的，依法给予处分：
（一）发现违法违规行为不予查处的；
（二）在监督过程中，索取或者接受他人财物，或者谋取其他利益的；
（三）违法实施行政许可、行政处罚的；
（四）其他玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「县级以上地方人民政府交通运输主管部门及其工作人员违反本条例规定，有下列情形之一的，依法给予处分：」
-/
def check_88fe87251209_52 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_88fe87251209_52 (x1 x2 x3 x4 : Bool) :
    check_88fe87251209_52 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_88fe87251209_52, and_assoc]
example : (check_88fe87251209_52 false false false false, check_88fe87251209_52 false false false true, check_88fe87251209_52 true false false false) =
    (false, true, true) := by decide

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文
第五十五条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_88fe87251209_55 := reached 20210101
theorem rule_88fe87251209_55 (d : Nat) (h : check_88fe87251209_55 d) (later : Nat) (le : d ≤ later) :
    check_88fe87251209_55 later := reached_later h le
example : ¬ check_88fe87251209_55 20201231 ∧ check_88fe87251209_55 20210101 := by
  unfold check_88fe87251209_55 reached
  decide

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文
第二十八条　经营性人力资源服务机构从事下列业务，应当自开展业务之日起十五日内向住所地县级以上地方人民政府人力资源社会保障行政部门备案：
（一）人力资源供求信息的收集和发布；
（二）就业和创业指导；
（三）人力资源管理咨询；
（四）人力资源测评；
（五）人力资源培训；
（六）人力资源服务外包业务承接；
（七）法律、行政法规和国家规定的其他需要备案管理的人力资源服务业务。
日数余量 · 「自开展业务之日起十五日内」
-/
def check_863a85107256_28 := remaining .day 15
theorem rule_863a85107256_28 (used : Nat) :
    (∃ r : Int, check_863a85107256_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_863a85107256_28 .day 14, check_863a85107256_28 .day 15, check_863a85107256_28 .day 16, check_863a85107256_28 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文
第三十条　经营性人力资源服务机构变更名称、住所、法定代表人或者终止经营活动的，应当办理变更登记或者注销登记手续，并自登记办理完毕之日起十五日内，书面报告住所地县级以上地方人民政府人力资源社会保障行政部门。
日数余量 · 「自登记办理完毕之日起十五日内」
-/
def check_863a85107256_30 := remaining .day 15
theorem rule_863a85107256_30 (used : Nat) :
    (∃ r : Int, check_863a85107256_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_863a85107256_30 .day 14, check_863a85107256_30 .day 15, check_863a85107256_30 .day 16, check_863a85107256_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文
第三十四条　人力资源服务机构开展服务，不得有下列行为：
（一）伪造、涂改、出租、出借、转让人力资源服务许可证；
（二）提供或者发布虚假招聘信息；
（三）为无合法证照的用人单位提供职业中介服务；
（四）为无合法身份证件的求职者提供职业中介服务；
（五）介绍求职者从事法律、行政法规禁止从事的职业；
（六）扣押求职者的居民身份证件和其他证件；
（七）以担保或者其他名义向求职者收取或者变相收取押金、保证金、风险金等财物；
（八）介绍未满十六周岁的未成年人就业；
（九）介绍用人单位或者求职者从事违法活动；
（十）采取欺诈、暴力、胁迫或者其他不正当手段开展人力资源服务活动；
（十一）以开展人力资源服务为名牟取不正当利益；
（十二）法律、法规禁止的其他行为。
禁止行为 · 「人力资源服务机构开展服务，不得有下列行为：」
-/
def check_863a85107256_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_863a85107256_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_863a85107256_34 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_863a85107256_34, and_assoc]
example : (check_863a85107256_34 false false false false false false false false false false false false, check_863a85107256_34 false false false false false false false false false false false true, check_863a85107256_34 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文
第三十九条　经营性人力资源服务机构接受用人单位委托，提供人力资源管理、开发、配置等人力资源服务外包的，不得有下列行为：
（一）以欺诈、胁迫、诱导劳动者注册为个体工商户等方式，改变用人单位与劳动者的劳动关系，帮助用人单位规避用工主体责任；
（二）以人力资源服务外包名义，实际上按劳务派遣，将劳动者派往其他单位工作；
（三）与用人单位串通侵害劳动者的合法权益。
禁止行为 · 「经营性人力资源服务机构接受用人单位委托，提供人力资源管理、开发、配置等人力资源服务外包的，不得有下列行为：」
-/
def check_863a85107256_39 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_863a85107256_39 (x1 x2 x3 : Bool) :
    check_863a85107256_39 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_863a85107256_39, and_assoc]
example : (check_863a85107256_39 false false false, check_863a85107256_39 false false true, check_863a85107256_39 true false false) =
    (false, true, true) := by decide

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文
第五十五条　经营性人力资源服务机构违反本条例第二十六条第一款规定，由县级以上地方人民政府人力资源社会保障行政部门予以关闭或者责令停止从事职业中介活动；有违法所得的，没收违法所得，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_863a85107256_55 := inBand 1000000 5000000
theorem rule_863a85107256_55 (fen : Nat) :
    check_863a85107256_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_863a85107256_55 999999, check_863a85107256_55 1000000, check_863a85107256_55 5000000, check_863a85107256_55 5000001) =
    (false, true, true, false) := by decide

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文
第五十六条　经营性人力资源服务机构违反本条例第三十九条规定，由县级以上地方人民政府人力资源社会保障行政部门责令改正；有违法所得的，没收违法所得；拒不改正的，处一万元以上五万元以下罚款；情节严重的，吊销人力资源服务许可证；给个人造成损害的，依法承担民事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_863a85107256_56 := inBand 1000000 5000000
theorem rule_863a85107256_56 (fen : Nat) :
    check_863a85107256_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_863a85107256_56 999999, check_863a85107256_56 1000000, check_863a85107256_56 5000000, check_863a85107256_56 5000001) =
    (false, true, true, false) := by decide

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文
第十一条　省气象主管机构应当每年统一组织确定人工影响天气作业点。作业点一经确定，县级以上气象主管机构应当在显著位置设置标识；原作业点不再使用的，其标识应当在三十日内撤除。
需要申请空域的作业点，由省气象主管机构会同有关飞行管制部门确定。
人工影响天气作业点及其配套设施所需用地应当纳入所在地国土空间规划，由当地人民政府予以保障。人工影响天气作业点新建、改建、运行维护等费用按照财政事权和支出责任纳入当地人民政府年度人工影响天气工作经费统一安排。
日数余量 · 「三十日内」
-/
def check_a6343aa00a7a_11 := remaining .day 30
theorem rule_a6343aa00a7a_11 (used : Nat) :
    (∃ r : Int, check_a6343aa00a7a_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a6343aa00a7a_11 .day 29, check_a6343aa00a7a_11 .day 30, check_a6343aa00a7a_11 .day 31, check_a6343aa00a7a_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文
第十三条　人工影响天气作业应当由人工影响天气作业单位依法实施。人工影响天气作业单位应当具备下列条件：
（一）有符合国家技术标准和要求的作业设备；
（二）有符合安全管理规定的库房、储存场所等设施；
（三）有经省级以上气象主管机构培训、考核合格的作业指挥、现场操作等作业人员；
（四）有完善的作业安全管理制度和作业设备的维护、运输、储存、保管等制度；
（五）省气象主管机构规定的其他条件。
全部条件 · 「人工影响天气作业单位应当具备下列条件：」
-/
def check_a6343aa00a7a_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_a6343aa00a7a_13 (x1 x2 x3 x4 x5 : Bool) :
    check_a6343aa00a7a_13 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_a6343aa00a7a_13, and_assoc]
example : (check_a6343aa00a7a_13 true true true true true, check_a6343aa00a7a_13 true true true true false, check_a6343aa00a7a_13 false true true true true) =
    (true, false, false) := by decide

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文
第三十四条　违反本条例第十二条规定，侵占人工影响天气作业场地或者损毁、擅自移动人工影响天气作业设施、设备的，由县级以上气象主管机构责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期未恢复原状或者采取其他补救措施的，由县级以上气象主管机构依法申请人民法院强制执行，并对违法个人处二百元以上一千元以下罚款，对违法单位处一万元以上五万元以下罚款；造成损害的，依法承担赔偿责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_a6343aa00a7a_34 := inBand 20000 100000
theorem rule_a6343aa00a7a_34 (fen : Nat) :
    check_a6343aa00a7a_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_a6343aa00a7a_34 19999, check_a6343aa00a7a_34 20000, check_a6343aa00a7a_34 100000, check_a6343aa00a7a_34 100001) =
    (false, true, true, false) := by decide

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文
第三十六条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_a6343aa00a7a_36 := reached 20251201
theorem rule_a6343aa00a7a_36 (d : Nat) (h : check_a6343aa00a7a_36 d) (later : Nat) (le : d ≤ later) :
    check_a6343aa00a7a_36 later := reached_later h le
example : ¬ check_a6343aa00a7a_36 20251130 ∧ check_a6343aa00a7a_36 20251201 := by
  unfold check_a6343aa00a7a_36 reached
  decide

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文
第二十条　有关机关和组织对交办的代表建议、批评和意见应当及时研究，对不属于本单位职责、需要调整承办单位的，应当自交办之日起七个工作日内提出申请，并说明意见和理由；省人大常委会代表工作机构或者省人民政府办公厅应当自收到申请之日起七个工作日内重新确定承办单位并交办。
工作日数余量 · 「自交办之日起七个工作日内」
-/
def check_99fcf72dac5d_20 := remaining .workday 7
theorem rule_99fcf72dac5d_20 (used : Nat) :
    (∃ r : Int, check_99fcf72dac5d_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_99fcf72dac5d_20 .workday 6, check_99fcf72dac5d_20 .workday 7, check_99fcf72dac5d_20 .workday 8, check_99fcf72dac5d_20 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文
第二十四条　禁止下列危害或者影响人民防空工程安全和防护能力的行为：
（一）占用、毁坏人民防空工程出入口和工程主体及工程配套设施；
（二）堵塞、毁坏人民防空工程的通风孔洞与排水设施；
（三）在危及人民防空工程安全范围内采石、取土、挖洞、开渠、爆破；
（四）向人民防空工程内排放废水、废气，倾倒垃圾和腐蚀性、放射性物质；
（五）其他危害或者影响人民防空工程安全和防护能力的行为。
禁止行为 · 「禁止下列危害或者影响人民防空工程安全和防护能力的行为：」
-/
def check_2dcc2e042df1_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2dcc2e042df1_24 (x1 x2 x3 x4 x5 : Bool) :
    check_2dcc2e042df1_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2dcc2e042df1_24, and_assoc]
example : (check_2dcc2e042df1_24 false false false false false, check_2dcc2e042df1_24 false false false false true, check_2dcc2e042df1_24 true false false false false) =
    (false, true, true) := by decide

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文
第四十条　有下列行为之一的，由县级以上地方人民政府人民防空主管部门对当事人给予警告，责令限期改正，并可以按照以下规定处罚；造成损失的，应当依法赔偿损失；确实无法整改的，应当按照规定缴纳防空地下室易地建设费；构成犯罪的，依法追究刑事责任：
（一）不按照国家规定的防护标准和质量标准修建人民防空工程的，对个人处以三千元以上五千元以下罚款，对单位处以三万元以上五万元以下罚款；
（二）未经竣工验收备案擅自投入使用人民防空工程的，对个人处以二千元以上五千元以下罚款，对单位处以二万元以上五万元以下罚款；
（三）损坏人民防空工程或者经批准拆除人民防空工程后拒不补建又不补缴易地建设费的，除执行本条例第二十六条规定外，面积不足一百平方米的，对个人处以五百元以上二千元以下罚款，对单位处以一万元以上二万元以下罚款；面积一百平方米以上的，对个人处以二千元以上五千元以下罚款，对单位处以二万元以上五万元以下罚款；
（四）占用人民防空通信专用频率、使用与防空警报相同的音响信号或者擅自拆除人民防空通信、警报设施的，对个人处以五百元以上二千元以下罚款，对单位处以一万元以上二万元以下罚款；拒不改正的，对个人处以二千元以上五千元以下罚款，对单位处以二万元以上五万元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_2dcc2e042df1_40 := inBand 300000 500000
theorem rule_2dcc2e042df1_40 (fen : Nat) :
    check_2dcc2e042df1_40 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_2dcc2e042df1_40 299999, check_2dcc2e042df1_40 300000, check_2dcc2e042df1_40 500000, check_2dcc2e042df1_40 500001) =
    (false, true, true, false) := by decide

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文
第二十三条　经营者违反本条例第五条规定，由价格主管部门或者法律规定的其他处罚机关责令其改正，没收违法所得，可并处违法所得五倍以下罚款；没有违法所得的，予以警告，可并处一千元以上二万元以下罚款。
情节严重的，除按前款规定处罚外，可依法责令其停业整顿，法律规定可吊销营业执照的，由工商行政管理机关依法吊销。
罚款区间 · 「一千元以上二万元以下罚款」
-/
def check_888be99381b8_23 := inBand 100000 2000000
theorem rule_888be99381b8_23 (fen : Nat) :
    check_888be99381b8_23 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_888be99381b8_23 99999, check_888be99381b8_23 100000, check_888be99381b8_23 2000000, check_888be99381b8_23 2000001) =
    (false, true, true, false) := by decide

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文
第十六条　行政机关及其工作人员对企业进行监督检查应当严格依照法律、法规、规章的规定进行，有下列情形之一的，企业有权拒绝：
（一）没有法律、法规、规章依据；
（二）执法人员少于二人；
（三）不出示有效执法证件；
（四）没有明确监督检查事项。
任一情形 · 「行政机关及其工作人员对企业进行监督检查应当严格依照法律、法规、规章的规定进行，有下列情形之一的，企业有权拒绝：」
-/
def check_88be323fca16_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_88be323fca16_16 (x1 x2 x3 x4 : Bool) :
    check_88be323fca16_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_88be323fca16_16, and_assoc]
example : (check_88be323fca16_16 false false false false, check_88be323fca16_16 false false false true, check_88be323fca16_16 true false false false) =
    (false, true, true) := by decide

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文
第二十三条　没有法律、法规依据，任何单位和个人不得有下列行为：
（一）要求企业停产停业，或者采取停止供应水、电、燃气以及其他生产所需物资等措施干扰企业正常生产经营活动；
（二）要求企业接受未经有权机关批准的考核、评比、评优、达标、升级、排序等活动；
（三）要求企业接受指定培训、指定服务、购买指定产品、购买有价证券或者商业保险；
（四）要求企业参加各类社会团体；
（五）在政务服务前要求企业自行检测、检验、认证、鉴定、公证或者提供证明；
（六）其他干扰企业正常生产经营活动或者违法增加企业负担的行为。
禁止行为 · 「没有法律、法规依据，任何单位和个人不得有下列行为：」
-/
def check_88be323fca16_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_88be323fca16_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_88be323fca16_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_88be323fca16_23, and_assoc]
example : (check_88be323fca16_23 false false false false false false, check_88be323fca16_23 false false false false false true, check_88be323fca16_23 true false false false false false) =
    (false, true, true) := by decide

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文
第十一条　协商代表一经产生必须在首次协商的五日前书面告知对方。
协商代表因更换、辞职、撤销、解除劳动合同等，造成空缺时，应当在十五日内依照本条例规定重新产生协商代表。
日数余量 · 「十五日内」
-/
def check_4f4d54f4ee91_11 := remaining .day 15
theorem rule_4f4d54f4ee91_11 (used : Nat) :
    (∃ r : Int, check_4f4d54f4ee91_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4f4d54f4ee91_11 .day 14, check_4f4d54f4ee91_11 .day 15, check_4f4d54f4ee91_11 .day 16, check_4f4d54f4ee91_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文
第十二条　集体协商任何一方均可以就签订集体合同或者专项集体合同以及相关事宜，以书面形式向对方提出协商要求，职工一方的书面要求可以通过工会提出。企业方书面要求由企业指派的协商代表提出。
一方书面提出协商要求的，另一方应当在收到书面要求之日起的十五日内以书面形式答复。无正当理由不得拒绝、拖延进行集体协商。
日数余量 · 「十五日内」
-/
def check_4f4d54f4ee91_12 := remaining .day 15
theorem rule_4f4d54f4ee91_12 (used : Nat) :
    (∃ r : Int, check_4f4d54f4ee91_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4f4d54f4ee91_12 .day 14, check_4f4d54f4ee91_12 .day 15, check_4f4d54f4ee91_12 .day 16, check_4f4d54f4ee91_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文
第十三条　企业与企业职工一方应当每年就劳动定额、工资分配和调整等事项进行集体协商。
有下列情形之一的，企业职工一方或者企业可以提出工资专项集体协商要求：
（一）本企业劳动生产率和经济效益变动的；
（二）本地区城镇居民消费价格指数持续较大变动的；
（三）当地人民政府发布的工资指导线变动的。
任一情形 · 「有下列情形之一的，企业职工一方或者企业可以提出工资专项集体协商要求：」
-/
def check_4f4d54f4ee91_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4f4d54f4ee91_13 (x1 x2 x3 : Bool) :
    check_4f4d54f4ee91_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4f4d54f4ee91_13, and_assoc]
example : (check_4f4d54f4ee91_13 false false false, check_4f4d54f4ee91_13 false false true, check_4f4d54f4ee91_13 true false false) =
    (false, true, true) := by decide

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文
第二十一条　集体合同草案通过后，由双方首席代表签字确认。
集体合同签字后，企业应当自签字之日起十日内将集体合同文本、附件及相关说明报送有管辖权的劳动行政主管部门。劳动行政主管部门应当办理登记手续。企业工会应当同时将集体合同文本、附件及相关说明报送上一级工会。
日数余量 · 「自签字之日起十日内」
-/
def check_4f4d54f4ee91_21 := remaining .day 10
theorem rule_4f4d54f4ee91_21 (used : Nat) :
    (∃ r : Int, check_4f4d54f4ee91_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4f4d54f4ee91_21 .day 9, check_4f4d54f4ee91_21 .day 10, check_4f4d54f4ee91_21 .day 11, check_4f4d54f4ee91_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文
第二十二条　劳动行政主管部门应当依法对集体合同进行审查。
劳动行政主管部门自收到集体合同文本之日起十五日内没有异议的，集体合同即行生效；认为集体合同协商主体资格、程序和内容违反法律、法规、规章的，应当提出审查意见，并将《集体合同审查意见书》送达集体协商双方。集体协商双方应当将劳动行政主管部门的审查意见向本方人员通报，并按本条例有关规定对相关部分修改后重新报送。
日数余量 · 「自收到集体合同文本之日起十五日内」
-/
def check_4f4d54f4ee91_22 := remaining .day 15
theorem rule_4f4d54f4ee91_22 (used : Nat) :
    (∃ r : Int, check_4f4d54f4ee91_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4f4d54f4ee91_22 .day 14, check_4f4d54f4ee91_22 .day 15, check_4f4d54f4ee91_22 .day 16, check_4f4d54f4ee91_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文
第二十三条　集体合同生效后，企业应当于十日内向全体职工公布。
日数余量 · 「十日内」
-/
def check_4f4d54f4ee91_23 := remaining .day 10
theorem rule_4f4d54f4ee91_23 (used : Nat) :
    (∃ r : Int, check_4f4d54f4ee91_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4f4d54f4ee91_23 .day 9, check_4f4d54f4ee91_23 .day 10, check_4f4d54f4ee91_23 .day 11, check_4f4d54f4ee91_23 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文
第二十五条　在集体合同有效期内，有下列情形之一的，协商双方均有权要求变更或者解除集体合同：
（一）订立集体合同所依据的法律、法规和政策被修改或者废止的；
（二）因不可抗力的原因致使集体合同无法履行或者部分无法履行的；
（三）企业破产、停产、兼并、转产、解散等，使集体合同无法履行的；
（四）双方约定的变更或者解除集体合同的条件出现的；
（五）法律、法规另有规定的。
提出变更或者解除集体合同要求的一方，应当以书面形式说明理由，并提供相关证据。双方应当在十五日内按照本条例规定进行集体协商。
日数余量 · 「十五日内」
-/
def check_4f4d54f4ee91_25 := remaining .day 15
theorem rule_4f4d54f4ee91_25 (used : Nat) :
    (∃ r : Int, check_4f4d54f4ee91_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4f4d54f4ee91_25 .day 14, check_4f4d54f4ee91_25 .day 15, check_4f4d54f4ee91_25 .day 16, check_4f4d54f4ee91_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文
第二十八条　集体协商、签订集体合同发生争议，双方应当协商解决。协商解决不成的，双方均可以书面向有管辖权的劳动行政主管部门提出协调处理申请；未提出申请的，劳动行政主管部门认为必要时也可以进行协调处理。
劳动行政主管部门应当自受理协调处理申请之日起三十日内处理完毕。期满未结束的，可以适当延长协调处理期限，但不得超过十五日。协调处理结果应当制作《协调处理协议书》。
日数余量 · 「自受理协调处理申请之日起三十日内」
-/
def check_4f4d54f4ee91_28 := remaining .day 30
theorem rule_4f4d54f4ee91_28 (used : Nat) :
    (∃ r : Int, check_4f4d54f4ee91_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4f4d54f4ee91_28 .day 29, check_4f4d54f4ee91_28 .day 30, check_4f4d54f4ee91_28 .day 31, check_4f4d54f4ee91_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文
第六十八条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_4cd3ec951b68_68 := reached 20220501
theorem rule_4cd3ec951b68_68 (d : Nat) (h : check_4cd3ec951b68_68 d) (later : Nat) (le : d ≤ later) :
    check_4cd3ec951b68_68 later := reached_later h le
example : ¬ check_4cd3ec951b68_68 20220430 ∧ check_4cd3ec951b68_68 20220501 := by
  unfold check_4cd3ec951b68_68 reached
  decide

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文
第二十一条　保护范围内禁止实施下列行为：
（一）擅自拆除传统风貌建筑；
（二）擅自改变传统风貌建筑原有的高度、体量、外观形象及色彩；
（三）擅自设置不符合成片整体保护要求的广告、招贴等户外标牌；
（四）堆放易燃、易爆和腐蚀性强的危险物品；
（五）开山、开矿、采石、采砂、违法占地搭建等破坏性行为；
（六）占用确定保留的园林绿地、古树名木、河湖水系、街巷道路等；
（七）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库、码头以及其他对环境有污染的设施等；
（八）其他严重影响传统风貌建筑安全和整体风貌的行为。
禁止行为 · 「保护范围内禁止实施下列行为：」
-/
def check_541ff0189d65_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_541ff0189d65_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_541ff0189d65_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_541ff0189d65_21, and_assoc]
example : (check_541ff0189d65_21 false false false false false false false false, check_541ff0189d65_21 false false false false false false false true, check_541ff0189d65_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文
第四十二条　违反本条例第二十一条规定的，由所在地县（市、区）人民政府传统风貌建筑主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，按照下列规定予以处罚；造成损失的，依法承担赔偿责任：
（一）违反第一项规定的，对单位处五万元以上十万元以下的罚款，对个人处一万元以上五万元以下的罚款；
（二）违反第二项、第三项、第四项规定的，对单位处一万元以上五万元以下的罚款，对个人处五千元以上一万元以下的罚款；
（三）违反第五项、第六项、第七项规定的，对单位处十万元以上五十万元以下的罚款，对个人处一万元以上五万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_541ff0189d65_42 := inBand 5000000 10000000
theorem rule_541ff0189d65_42 (fen : Nat) :
    check_541ff0189d65_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_541ff0189d65_42 4999999, check_541ff0189d65_42 5000000, check_541ff0189d65_42 10000000, check_541ff0189d65_42 10000001) =
    (false, true, true, false) := by decide

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文
第二十条　违反本条例第七条第一款规定，不具备相应条件从事非高危险性体育项目经营活动的，由有关行政管理部门责令限期整改，逾期不整改的，处以三千元以上一万元以下的罚款；对拒不整改或者经整改仍不符合规定的，依法责令停业整顿。法律、法规另有规定的，从其规定。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_a3a2749317dd_20 := inBand 300000 1000000
theorem rule_a3a2749317dd_20 (fen : Nat) :
    check_a3a2749317dd_20 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_a3a2749317dd_20 299999, check_a3a2749317dd_20 300000, check_a3a2749317dd_20 1000000, check_a3a2749317dd_20 1000001) =
    (false, true, true, false) := by decide

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文
第二十二条　违反本条例第十六条规定的，由县级以上地方人民政府体育行政管理部门责令限期改正；逾期不改正的，处以一千元以上二千元以下的罚款。造成人身伤害的，依法承担法律责任。
罚款区间 · 「一千元以上二千元以下的罚款」
-/
def check_a3a2749317dd_22 := inBand 100000 200000
theorem rule_a3a2749317dd_22 (fen : Nat) :
    check_a3a2749317dd_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_a3a2749317dd_22 99999, check_a3a2749317dd_22 100000, check_a3a2749317dd_22 200000, check_a3a2749317dd_22 200001) =
    (false, true, true, false) := by decide

/- 《福建省促进两岸标准共通条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b43c82f556d05
原文
第十八条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_2447ad7fab9c_18 := reached 20260101
theorem rule_2447ad7fab9c_18 (d : Nat) (h : check_2447ad7fab9c_18 d) (later : Nat) (le : d ≤ later) :
    check_2447ad7fab9c_18 later := reached_later h le
example : ¬ check_2447ad7fab9c_18 20251231 ∧ check_2447ad7fab9c_18 20260101 := by
  unfold check_2447ad7fab9c_18 reached
  decide

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文
第二十二条　县级以上地方人民政府规定禁止现场搅拌混凝土和砂浆区域范围内的工程建设项目，有下列情形之一，需要现场搅拌的，建设单位应当在开工前十五日内向县级以上地方人民政府散装水泥行政主管部门备案，散装水泥行政主管部门应当及时进行现场核实：
（一）因交通运输条件限制，专用运输车辆无法到达施工现场的；
（二）施工现场三十公里范围内，没有预拌混凝土和预拌砂浆销售的；
（三）建设工程混凝土使用总量二百立方米以下或者砂浆使用总量一百吨以下的；
（四）需使用特种类型混凝土、砂浆，预拌混凝土和预拌砂浆生产企业无法提供的。
任一情形 · 「县级以上地方人民政府规定禁止现场搅拌混凝土和砂浆区域范围内的工程建设项目，有下列情形之一，需要现场搅拌的，建设单位应当在开工前十五日内向县级以上地方人民政府散装水泥行政主管部门备案，散装水泥行政主管部门应当及时进行现场核实：」
-/
def check_c40d9fef15ef_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c40d9fef15ef_22 (x1 x2 x3 x4 : Bool) :
    check_c40d9fef15ef_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c40d9fef15ef_22, and_assoc]
example : (check_c40d9fef15ef_22 false false false false, check_c40d9fef15ef_22 false false false true, check_c40d9fef15ef_22 true false false false) =
    (false, true, true) := by decide

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文
第三十四条　违反本条例第二十八条第三款规定，茶叶生产企业和农民专业合作经济组织未建立茶叶生产记录，或者伪造茶叶生产记录的，由有关行政管理部门责令改正；拒不改正的，可以处二百元以上二千元以下罚款。
违反本条例第二十八条第四款规定，茶叶经营企业未建立进货查验记录制度的，由有关行政管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
违反本条例第二十八条第三款、第四款规定，销售不符合茶叶质量安全标准的茶叶产品的，由有关行政管理部门没收违法所得和不合格茶叶产品；不合格茶叶产品货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款；情节严重的，吊销许可证。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_f3dcf22360fa_34 := inBand 20000 200000
theorem rule_f3dcf22360fa_34 (fen : Nat) :
    check_f3dcf22360fa_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_f3dcf22360fa_34 19999, check_f3dcf22360fa_34 20000, check_f3dcf22360fa_34 200000, check_f3dcf22360fa_34 200001) =
    (false, true, true, false) := by decide

/- 《福建省促进首台（套）技术装备推广应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f08aa998963b6
原文
第十七条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_adacbab48a8b_17 := reached 20240701
theorem rule_adacbab48a8b_17 (d : Nat) (h : check_adacbab48a8b_17 d) (later : Nat) (le : d ≤ later) :
    check_adacbab48a8b_17 later := reached_later h le
example : ¬ check_adacbab48a8b_17 20240630 ∧ check_adacbab48a8b_17 20240701 := by
  unfold check_adacbab48a8b_17 reached
  decide

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文
第二十三条　公众使用公共文化设施，参加公共文化活动，应当遵守法律法规的规定，遵守公共秩序和公共文化设施管理单位的管理制度，不得有下列行为：
（一）损毁、破坏公共文化设施设备和物品；
（二）从事违背公序良俗的活动；
（三）实施影响他人正常工作、学习、生活的行为；
（四）法律、法规禁止的其他行为。
禁止行为 · 「公众使用公共文化设施，参加公共文化活动，应当遵守法律法规的规定，遵守公共秩序和公共文化设施管理单位的管理制度，不得有下列行为：」
-/
def check_21e41f5ac9d3_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_21e41f5ac9d3_23 (x1 x2 x3 x4 : Bool) :
    check_21e41f5ac9d3_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_21e41f5ac9d3_23, and_assoc]
example : (check_21e41f5ac9d3_23 false false false false, check_21e41f5ac9d3_23 false false false true, check_21e41f5ac9d3_23 true false false false) =
    (false, true, true) := by decide

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文
第五十一条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_21e41f5ac9d3_51 := reached 20250601
theorem rule_21e41f5ac9d3_51 (d : Nat) (h : check_21e41f5ac9d3_51 d) (later : Nat) (le : d ≤ later) :
    check_21e41f5ac9d3_51 later := reached_later h le
example : ¬ check_21e41f5ac9d3_51 20250531 ∧ check_21e41f5ac9d3_51 20250601 := by
  unfold check_21e41f5ac9d3_51 reached
  decide

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文
第二十四条　被依法暂扣物品、证件的当事人，应当在十个工作日内到交通主管部门接受处理。对当事人前来接受处理的，交通主管部门必须在二十四小时内作出处理决定；对逾期一个月仍不前来接受处理的，交通主管部门有权对暂扣物品依法进行处理。
交通主管部门暂扣物品、证件，必须向当事人出具统一的暂扣凭证，在当事人接受处理后，必须立即将暂扣的物品、证件归还；因保管不善给当事人造成损失的，应当依法给予赔偿。
工作日数余量 · 「十个工作日内」
-/
def check_aafcd7199ffd_24 := remaining .workday 10
theorem rule_aafcd7199ffd_24 (used : Nat) :
    (∃ r : Int, check_aafcd7199ffd_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_aafcd7199ffd_24 .workday 9, check_aafcd7199ffd_24 .workday 10, check_aafcd7199ffd_24 .workday 11, check_aafcd7199ffd_24 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文
第二十九条　违反本条例规定，有下列情形之一的，由县级以上人民政府交通主管部门按照下列规定予以处罚：
（一）占用公路、公路用地从事经营性车辆加水或者填塞公路边沟的，责令限期改正；逾期未改正的，处以一千元以上五千元以下罚款；
（二）在小型公路桥梁周围一百米内挖砂、采石、取土、倾倒废弃物、实施爆破作业等危及公路桥梁安全的，责令停止违法行为；情节严重的，处以一千元以上二万元以下罚款；
（三）未经批准在公路两侧建筑控制区内改建、扩建建筑物、地面构筑物和公路服务设施的，责令限期拆除新增的部分；逾期仍未拆除的，由交通主管部门拆除，所需费用由责任者承担；情节严重的，可处以五万元以下罚款；
（四）在公路两侧建筑控制区内擅自设置广告牌的，责令限期拆除；逾期未拆除的，由交通主管部门拆除，所需费用由责任者承担。
任一情形 · 「违反本条例规定，有下列情形之一的，由县级以上人民政府交通主管部门按照下列规定予以处罚：」
-/
def check_aafcd7199ffd_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_aafcd7199ffd_29 (x1 x2 x3 x4 : Bool) :
    check_aafcd7199ffd_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_aafcd7199ffd_29, and_assoc]
example : (check_aafcd7199ffd_29 false false false false, check_aafcd7199ffd_29 false false false true, check_aafcd7199ffd_29 true false false false) =
    (false, true, true) := by decide

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文
第十七条　有下列情形之一的，可以在划定陆地、水域军事禁区范围的同时，在禁区外围划定安全控制范围：
（一）军事禁区面积较小，仅在军事禁区内采取防护措施，不足以保证军事设施安全保密和使用效能；
（二）军事禁区内的军事设施具有重大危险因素；
（三）军事禁区内的军事设施有防电磁辐射、电磁干扰等特殊技术要求；
（四）法律、法规和国家规定的其他特殊保护情形。
任一情形 · 「有下列情形之一的，可以在划定陆地、水域军事禁区范围的同时，在禁区外围划定安全控制范围：」
-/
def check_491f1fac0240_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_491f1fac0240_17 (x1 x2 x3 x4 : Bool) :
    check_491f1fac0240_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_491f1fac0240_17, and_assoc]
example : (check_491f1fac0240_17 false false false false, check_491f1fac0240_17 false false false true, check_491f1fac0240_17 true false false false) =
    (false, true, true) := by decide

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文
第三十条　本条例自2026年8月1日起施行。
施行日 · 「本条例自2026年8月1日起施行。」
-/
def check_491f1fac0240_30 := reached 20260801
theorem rule_491f1fac0240_30 (d : Nat) (h : check_491f1fac0240_30 d) (later : Nat) (le : d ≤ later) :
    check_491f1fac0240_30 later := reached_later h le
example : ¬ check_491f1fac0240_30 20260731 ∧ check_491f1fac0240_30 20260801 := by
  unfold check_491f1fac0240_30 reached
  decide

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文
第二十八条　违反本条例第九条第二款规定的，由农业机械管理部门没收假冒伪劣零配件，收缴并强制报废已达到报废标准的农业机械，没收违法所得，并处二百元以上二千元以下罚款。
违反本条例第九条第三款规定，因维修质量不合格给使用者造成损失的，应当承担赔偿责任；引发农业机械事故的，应当按照过错程度承担事故责任，并由农业机械管理部门视其情节轻重，处五百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_258f51bbffcd_28 := inBand 20000 200000
theorem rule_258f51bbffcd_28 (fen : Nat) :
    check_258f51bbffcd_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_258f51bbffcd_28 19999, check_258f51bbffcd_28 20000, check_258f51bbffcd_28 200000, check_258f51bbffcd_28 200001) =
    (false, true, true, false) := by decide

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文
第二十九条　违反本条例第十五条第三款规定的，由农业机械管理部门通知当事人提供相应的牌证标志；对无法当场提供的，暂扣农业机械至提供相应牌证标志为止。
违反本条例第十五条第四款规定的，由农业机械管理部门收缴有关牌证标志，暂扣农业机械，对使用伪造、变造牌证标志的，并处二百元以上一千元以下罚款；对伪造、变造牌证标志的，并处一千元以上二千元以下罚款；构成犯罪的，依法追究刑事责任。当事人提供相应的合法证明或者补办相应手续的，应当及时退还农业机械。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_258f51bbffcd_29 := inBand 20000 100000
theorem rule_258f51bbffcd_29 (fen : Nat) :
    check_258f51bbffcd_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_258f51bbffcd_29 19999, check_258f51bbffcd_29 20000, check_258f51bbffcd_29 100000, check_258f51bbffcd_29 100001) =
    (false, true, true, false) := by decide

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文
第三十一条　违反本条例第十七条第一款规定，发生在道路以外的乡（镇）、村道和田间、场院的违法行为，由农业机械管理部门对违章载人的，责令改正，拒不改正的，处五十元以上二百元以下罚款；对饮酒后驾驶的，给予警告，并可处一百元以上三百元以下罚款；对醉酒后驾驶的，约束醉酒人员不得驾驶至酒醒，暂扣三十日以上六十日以下驾驶证，并处三百元以上五百元以下罚款。
违反本条例第十七条第二款规定的，由农业机械管理部门对无证驾驶或者驾驶与准驾机型不符的人员，处二百元以上五百元以下罚款，并责令其补办相应手续；对驾驶无牌、无证的实行牌证管理的自走式农业机械的，暂扣该农业机械，并可处一百元以上二百元以下罚款。当事人补办相应手续后应当及时退还农业机械。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_258f51bbffcd_31 := inBand 5000 20000
theorem rule_258f51bbffcd_31 (fen : Nat) :
    check_258f51bbffcd_31 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_258f51bbffcd_31 4999, check_258f51bbffcd_31 5000, check_258f51bbffcd_31 20000, check_258f51bbffcd_31 20001) =
    (false, true, true, false) := by decide

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文
第三十二条　违反本条例第二十条规定，在禁止养殖区域内建设畜禽养殖场、养殖小区的，由县级以上地方人民政府环境保护主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下的罚款，并报县级以上人民政府责令拆除或者关闭。在饮用水水源保护区建设畜禽养殖场、养殖小区的，由县级以上地方人民政府环境保护主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_c793095b1b84_32 := inBand 3000000 10000000
theorem rule_c793095b1b84_32 (fen : Nat) :
    check_c793095b1b84_32 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_c793095b1b84_32 2999999, check_c793095b1b84_32 3000000, check_c793095b1b84_32 10000000, check_c793095b1b84_32 10000001) =
    (false, true, true, false) := by decide

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文
第四十五条　违反本条例第二十七条规定，农产品生产企业、农民专业合作社、已办理市场主体登记的家庭农场、畜禽屠宰厂（场、点）、从事农产品收购的单位或者个人未按照规定录入追溯信息、生成追溯凭证的，由县级以上地方人民政府农业农村、海洋与渔业、林业主管部门按照各自职责责令限期改正，给予警告；逾期未改正的，可以处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_7638779670e2_45 := inBand 200000 1000000
theorem rule_7638779670e2_45 (fen : Nat) :
    check_7638779670e2_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_7638779670e2_45 199999, check_7638779670e2_45 200000, check_7638779670e2_45 1000000, check_7638779670e2_45 1000001) =
    (false, true, true, false) := by decide

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文
第四十六条　违反本条例第二十九条规定，食品生产企业、食用农产品批发销售者、中型及以上超市、实行统一配送经营方式的食品经营企业、中型及以上餐饮服务单位、集体用餐配送单位、中央厨房、连锁餐饮企业、学校食堂（含托幼机构食堂）、养老机构食堂、医疗机构食堂采购食用农产品，未查验并留存追溯凭证或者其他质量安全合格证明的，由县级以上地方人民政府市场监督管理部门责令限期改正，给予警告；逾期未改正的，可以处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_7638779670e2_46 := inBand 200000 1000000
theorem rule_7638779670e2_46 (fen : Nat) :
    check_7638779670e2_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_7638779670e2_46 199999, check_7638779670e2_46 200000, check_7638779670e2_46 1000000, check_7638779670e2_46 1000001) =
    (false, true, true, false) := by decide

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文
第四十八条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_7638779670e2_48 := reached 20250701
theorem rule_7638779670e2_48 (d : Nat) (h : check_7638779670e2_48 d) (later : Nat) (le : d ≤ later) :
    check_7638779670e2_48 later := reached_later h le
example : ¬ check_7638779670e2_48 20250630 ∧ check_7638779670e2_48 20250701 := by
  unfold check_7638779670e2_48 reached
  decide

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文
第二十二条　县（市、区）人民政府应当统筹协调华侨历史文化遗存保护和经济社会发展的关系，在不损害所有权人合法权益的前提下，根据不可移动的华侨历史文化遗存的规模、内容、保护价值、周边环境等状况，征求所有权人、使用权人和专家意见后划定合理保护范围并予以公布。
在划定的保护范围内，禁止下列行为：
（一）生产、存储或者经营易燃、易爆、易腐蚀等物品；
（二）擅自建设影响遗存安全及其环境的项目；
（三）安装影响遗存安全的设施设备；
（四）种植影响遗存安全的植物；
（五）刻划、涂污或者以其他方式损坏遗存；
（六）擅自设置影响遗存风貌整体保护要求的广告、招贴等户外标牌；
（七）损毁或者擅自设置、移动、遮挡、涂改、拆除遗存保护标志；
（八）其他严重影响、危害、破坏遗存环境和安全的行为。
禁止行为 · 「在划定的保护范围内，禁止下列行为：」
-/
def check_b7c73e090ffa_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b7c73e090ffa_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b7c73e090ffa_22 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b7c73e090ffa_22, and_assoc]
example : (check_b7c73e090ffa_22 false false false false false false false false, check_b7c73e090ffa_22 false false false false false false false true, check_b7c73e090ffa_22 true false false false false false false false) =
    (false, true, true) := by decide

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文
第四十条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_b7c73e090ffa_40 := reached 20260701
theorem rule_b7c73e090ffa_40 (d : Nat) (h : check_b7c73e090ffa_40 d) (later : Nat) (le : d ≤ later) :
    check_b7c73e090ffa_40 later := reached_later h le
example : ¬ check_b7c73e090ffa_40 20260630 ∧ check_b7c73e090ffa_40 20260701 := by
  unfold check_b7c73e090ffa_40 reached
  decide

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文
第十七条　历史文化名城、街区、名镇、名村和传统村落经批准公布后，所在地城市、县人民政府应当自批准公布之日起三十日内通过政府门户网站、现场公告牌、新闻媒体等形式，向社会公布保护范围。
历史文化名城、街区、名镇、名村所在地城市、县人民政府，应当自批准公布之日起一年内组织编制完成相应的保护规划，并报送省人民政府审批。
未被批准公布为历史文化名村的传统村落所在地乡（镇）人民政府应当自传统村落名录公布之日起一年内组织编制完成相应的保护规划，报送城市、县人民政府审批并报省人民政府住房和城乡建设主管部门备案。
日数余量 · 「自批准公布之日起三十日内」
-/
def check_87beb5c038b7_17 := remaining .day 30
theorem rule_87beb5c038b7_17 (used : Nat) :
    (∃ r : Int, check_87beb5c038b7_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_87beb5c038b7_17 .day 29, check_87beb5c038b7_17 .day 30, check_87beb5c038b7_17 .day 31, check_87beb5c038b7_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文
第三十条　在历史文化名城、街区、名镇、名村和传统村落保护范围内禁止进行下列行为：
（一）开山、采石、采砂、开矿、毁林开荒等破坏传统格局和历史风貌的；
（二）占用保护规划确定保留的园林绿地、古树名木、河湖水系、道路等；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库、码头等；
（四）修建损害传统格局和历史风貌的建筑物、构筑物和其他设施；
（五）设置破坏或者影响风貌的广告、标牌、招贴；
（六）随处倾倒垃圾、排放污水等污染环境的；
（七）损毁非物质文化遗产组成部分的实物和场所；
（八）法律、法规禁止的其他行为。
禁止行为 · 「在历史文化名城、街区、名镇、名村和传统村落保护范围内禁止进行下列行为：」
-/
def check_87beb5c038b7_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_87beb5c038b7_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_87beb5c038b7_30 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_87beb5c038b7_30, and_assoc]
example : (check_87beb5c038b7_30 false false false false false false false false, check_87beb5c038b7_30 false false false false false false false true, check_87beb5c038b7_30 true false false false false false false false) =
    (false, true, true) := by decide

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文
第四十一条　禁止任何单位或者个人进行下列行为：
（一）在历史建筑上刻划、涂污；
（二）在历史建筑内堆放易燃、易爆和腐蚀性的物品；
（三）拆卸、转让历史建筑的构件；
（四）擅自对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质；
（五）擅自改变历史建筑原有的高度、体量、外观形象及色彩；
（六）擅自迁移、拆除历史建筑；
（七）其他损坏历史建筑的行为。
禁止行为 · 「禁止任何单位或者个人进行下列行为：」
-/
def check_87beb5c038b7_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_87beb5c038b7_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_87beb5c038b7_41 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_87beb5c038b7_41, and_assoc]
example : (check_87beb5c038b7_41 false false false false false false false, check_87beb5c038b7_41 false false false false false false true, check_87beb5c038b7_41 true false false false false false false) =
    (false, true, true) := by decide

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文
第五十二条　违反本条例规定，有下列行为之一的，由城市、县人民政府城乡规划（建设）主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；造成严重后果的，对单位并处五万元以上二十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）修建损害传统格局和历史风貌的建筑物、构筑物和其他设施；
（二）设置破坏或者影响风貌的广告、标牌、招贴；
（三）随处倾倒垃圾、排放污水等污染环境的行为；
（四）损毁非物质文化遗产组成部分的实物和场所；
（五）在历史建筑内堆放易燃、易爆和腐蚀性的物品；
（六）拆卸、转让历史建筑的构件；
（七）擅自改变历史建筑原有的高度、体量、外观形象及色彩。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_87beb5c038b7_52 := inBand 5000000 20000000
theorem rule_87beb5c038b7_52 (fen : Nat) :
    check_87beb5c038b7_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_87beb5c038b7_52 4999999, check_87beb5c038b7_52 5000000, check_87beb5c038b7_52 20000000, check_87beb5c038b7_52 20000001) =
    (false, true, true, false) := by decide

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文
第五十五条　本条例自2017年7月1日起施行。
施行日 · 「本条例自2017年7月1日起施行。」
-/
def check_87beb5c038b7_55 := reached 20170701
theorem rule_87beb5c038b7_55 (d : Nat) (h : check_87beb5c038b7_55 d) (later : Nat) (le : d ≤ later) :
    check_87beb5c038b7_55 later := reached_later h le
example : ¬ check_87beb5c038b7_55 20170630 ∧ check_87beb5c038b7_55 20170701 := by
  unfold check_87beb5c038b7_55 reached
  decide

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文
第十条　县、乡两级选举委员会的职责：
（一）宣传和执行《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》和本实施细则，严格依法办事；
（二）制定本级人民代表大会选举工作计划，确定选举日；
（三）划分选区，分配各选区应选代表名额；
（四）组织各选区进行选民登记，审查选民资格，公布选民名单，印发选民证；受理对选民名单不同意见的申诉，并在三日内作出处理决定；
（五）组织各选区推荐代表候选人；了解核实代表候选人的情况；根据较多数选民的意见，确定和公布正式代表候选人名单；
（六）向选民介绍代表候选人的情况；根据选民的书面要求，组织代表候选人与选民见面；
（七）主持投票选举，组织各选区选民投票选举代表，依法确定选举结果是否有效，公布当选代表名单；
（八）训练选举工作人员；
（九）受理有关选举的来信来访；
（十）及时协调有关部门调查处理破坏选举的行为；
（十一）及时公布选举信息；
（十二）做好换届选举的档案工作；
（十三）法律法规规定的其他职责。
日数余量 · 「三日内」
-/
def check_27c48bbf3fdd_10 := remaining .day 3
theorem rule_27c48bbf3fdd_10 (used : Nat) :
    (∃ r : Int, check_27c48bbf3fdd_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_27c48bbf3fdd_10 .day 2, check_27c48bbf3fdd_10 .day 3, check_27c48bbf3fdd_10 .day 4, check_27c48bbf3fdd_10 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文
第十五条　县级人民代表大会和乡镇人民代表大会的代表名额经确定后，不再变动。如果由于行政区划变动或者由于重大工程建设等原因造成人口较大变动的，该级人民代表大会的代表总名额依照本实施细则的规定重新确定。
依照前款规定重新确定代表名额的，省人民代表大会常务委员会应当在三十日内将重新确定代表名额的情况报全国人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_27c48bbf3fdd_15 := remaining .day 30
theorem rule_27c48bbf3fdd_15 (used : Nat) :
    (∃ r : Int, check_27c48bbf3fdd_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_27c48bbf3fdd_15 .day 29, check_27c48bbf3fdd_15 .day 30, check_27c48bbf3fdd_15 .day 31, check_27c48bbf3fdd_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文
第二十九条　选民名单应在选举日的二十日以前以选区为单位公布。凭选民证参加投票选举的，应在选举前发给选民证。
选民名单公布以后，选民情况如有变动，应在选举日以前予以补正、公布。
对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会对申诉意见，应在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向人民法院起诉，人民法院应在选举日以前作出判决。人民法院的判决为最后决定。
日数余量 · 「五日内」
-/
def check_27c48bbf3fdd_29 := remaining .day 5
theorem rule_27c48bbf3fdd_29 (used : Nat) :
    (∃ r : Int, check_27c48bbf3fdd_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_27c48bbf3fdd_29 .day 4, check_27c48bbf3fdd_29 .day 5, check_27c48bbf3fdd_29 .day 6, check_27c48bbf3fdd_29 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文
第三十三条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_3f50f37c1f6e_33 := reached 20250701
theorem rule_3f50f37c1f6e_33 (d : Nat) (h : check_3f50f37c1f6e_33 d) (later : Nat) (le : d ≤ later) :
    check_3f50f37c1f6e_33 later := reached_later h le
example : ¬ check_3f50f37c1f6e_33 20250630 ∧ check_3f50f37c1f6e_33 20250701 := by
  unfold check_3f50f37c1f6e_33 reached
  decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文
第十四条　国家机关、人民团体、企业事业组织和其他社会组织发现其工作人员有下列情形之一的，应当立即向国家安全机关报告，及时采取补救措施，并配合国家安全机关依法查处：
（一）在涉密岗位工作或者离开涉密岗位未满国家规定脱密期限的人员未经批准私自出国（境）的；
（二）可能被境外机构、组织、个人策反、引诱、胁迫、收买的；
（三）在境外擅离职守、滞留不归的；
（四）可能为境外窃取、刺探、收买、非法提供国家秘密或者情报以及其他关系国家安全和利益的文件、数据、资料、物品的；
（五）可能参加间谍组织、敌对组织的；
（六）其他可能涉嫌间谍行为的情形。
任一情形 · 「国家机关、人民团体、企业事业组织和其他社会组织发现其工作人员有下列情形之一的，应当立即向国家安全机关报告，及时采取补救措施，并配合国家安全机关依法查处：」
-/
def check_d97fede34703_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d97fede34703_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d97fede34703_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d97fede34703_14, and_assoc]
example : (check_d97fede34703_14 false false false false false false, check_d97fede34703_14 false false false false false true, check_d97fede34703_14 true false false false false false) =
    (false, true, true) := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文
第四十三条　个人和组织不得故意阻碍国家安全机关依法执行任务，有下列行为之一的，由国家安全机关依法追究责任：
（一）故意提供虚假信息干扰国家安全机关依法执行任务的；
（二）有法定职责义务且有条件配合，拒不配合的；
（三）法律、法规规定的其他故意阻碍国家安全机关依法执行任务的行为。
任一情形 · 「个人和组织不得故意阻碍国家安全机关依法执行任务，有下列行为之一的，由国家安全机关依法追究责任：」
-/
def check_d97fede34703_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d97fede34703_43 (x1 x2 x3 : Bool) :
    check_d97fede34703_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d97fede34703_43, and_assoc]
example : (check_d97fede34703_43 false false false, check_d97fede34703_43 false false true, check_d97fede34703_43 true false false) =
    (false, true, true) := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文
第四十五条　国家机关、人民团体、企业事业组织和其他社会组织未依法履行反间谍安全防范义务的，国家安全机关可以责令改正；未按照要求改正的，国家安全机关可以约谈相关负责人，必要时可以将约谈情况通报该单位上级主管部门；产生危害后果或者不良影响的，国家安全机关可以予以警告、通报批评。
有下列情形之一的，国家安全机关将有关问题线索移送给有管理权限的部门，对负有责任的领导人员和直接责任人员依法给予处分：
（一）因不履行或者不正确履行反间谍安全防范义务，致使本单位发生间谍、叛逃、窃密、泄密等危害国家安全案事件的；
（二）因拒不改正或者未按照要求改正，导致存在重大安全风险隐患的；
（三）阻挠、干扰、拒不配合开展反间谍安全防范工作的；
（四）拒不接受约谈的。
任一情形 · 「有下列情形之一的，国家安全机关将有关问题线索移送给有管理权限的部门，对负有责任的领导人员和直接责任人员依法给予处分：」
-/
def check_d97fede34703_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d97fede34703_45 (x1 x2 x3 x4 : Bool) :
    check_d97fede34703_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d97fede34703_45, and_assoc]
example : (check_d97fede34703_45 false false false false, check_d97fede34703_45 false false false true, check_d97fede34703_45 true false false false) =
    (false, true, true) := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文
第四十七条　个人和组织违反本条例第四十二条第二款规定，未经国家安全机关同意，有下列行为之一，造成泄露反间谍工作秘密的，由国家安全机关予以警告，责令改正，可以处一千元以下罚款：
（一）拍摄、复印、扫描、留存国家安全机关工作人员执法证件的；
（二）将国家安全机关工作人员依法执行任务的录音、录像上传至互联网的。
任一情形 · 「个人和组织违反本条例第四十二条第二款规定，未经国家安全机关同意，有下列行为之一，造成泄露反间谍工作秘密的，由国家安全机关予以警告，责令改正，可以处一千元以下罚款：」
-/
def check_d97fede34703_47 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_d97fede34703_47 (x1 x2 : Bool) :
    check_d97fede34703_47 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_d97fede34703_47]
example : (check_d97fede34703_47 false false, check_d97fede34703_47 false true, check_d97fede34703_47 true false) =
    (false, true, true) := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文
第四十九条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_d97fede34703_49 := reached 20260501
theorem rule_d97fede34703_49 (d : Nat) (h : check_d97fede34703_49 d) (later : Nat) (le : d ≤ later) :
    check_d97fede34703_49 later := reached_later h le
example : ¬ check_d97fede34703_49 20260430 ∧ check_d97fede34703_49 20260501 := by
  unfold check_d97fede34703_49 reached
  decide

/- 《福建省发挥村规民约基层治理作用若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a21b1d0e81
原文
第九条　本规定自2023年9月1日起施行。
施行日 · 「本规定自2023年9月1日起施行。」
-/
def check_afb6a2c5458e_9 := reached 20230901
theorem rule_afb6a2c5458e_9 (d : Nat) (h : check_afb6a2c5458e_9 d) (later : Nat) (le : d ≤ later) :
    check_afb6a2c5458e_9 later := reached_later h le
example : ¬ check_afb6a2c5458e_9 20230831 ∧ check_afb6a2c5458e_9 20230901 := by
  unfold check_afb6a2c5458e_9 reached
  decide

/- 《福建省台湾船舶停泊点管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016545f89fc202cf
原文
第六条　公安边防部门发现船上人员有下列情形之一的，不予批准上岸：
（一）无任何证件证明是台湾居民的；
（二）有提供假证等欺骗行为的；
（三）被遣送出境人员在不准入境期限内的；
（四）严重传染病患者和无人照料的精神病患者。
任一情形 · 「公安边防部门发现船上人员有下列情形之一的，不予批准上岸：」
-/
def check_bc1610477d42_6 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bc1610477d42_6 (x1 x2 x3 x4 : Bool) :
    check_bc1610477d42_6 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bc1610477d42_6, and_assoc]
example : (check_bc1610477d42_6 false false false false, check_bc1610477d42_6 false false false true, check_bc1610477d42_6 true false false false) =
    (false, true, true) := by decide

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文
第十一条　规范性文件应当自公布之日起三十日内报送备案。必要时，人大常委会指定的工作机构可以要求报备机关对指定的规范性文件即时报送备案。
报送备案的材料应当包括备案报告、规范性文件文本、制定文件的说明、公布情况。报送规章备案还应当提供立法依据表。
报送备案应当提供纸质文件和电子文件。纸质文件应当按照规定的格式、数量报送，电子文件应当通过人大常委会备案审查信息平台报送。
报备机关应当在每年一月底前将上一年度制定、修改、废止的规范性文件目录报送人大常委会指定的工作机构备查。经查属于本条例第九条、第十条范围的规范性文件未向人大常委会报送备案的，报备机关应当补充报送备案。
日数余量 · 「自公布之日起三十日内」
-/
def check_74d45ed4ac3e_11 := remaining .day 30
theorem rule_74d45ed4ac3e_11 (used : Nat) :
    (∃ r : Int, check_74d45ed4ac3e_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_74d45ed4ac3e_11 .day 29, check_74d45ed4ac3e_11 .day 30, check_74d45ed4ac3e_11 .day 31, check_74d45ed4ac3e_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文
第十六条　人大常委会指定的工作机构应当根据备案文件内容，将规范性文件分送有关人大专门委员会、人大常委会工作机构审查。
规范性文件的内容涉及多个人大专门委员会或者人大常委会工作机构职责范围的，人大常委会指定的工作机构应当同时分送有关人大专门委员会、人大常委会工作机构。
人大专门委员会、人大常委会工作机构对分送审查的规范性文件，应当自收到之日起三十日内提出审查意见，交由人大常委会指定的工作机构汇总研究。
日数余量 · 「自收到之日起三十日内」
-/
def check_74d45ed4ac3e_16 := remaining .day 30
theorem rule_74d45ed4ac3e_16 (used : Nat) :
    (∃ r : Int, check_74d45ed4ac3e_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_74d45ed4ac3e_16 .day 29, check_74d45ed4ac3e_16 .day 30, check_74d45ed4ac3e_16 .day 31, check_74d45ed4ac3e_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文
第二十五条　人大专门委员会、人大常委会工作机构经审查研究，认为规范性文件存在本条例第十四条所列情形需要予以纠正的，应当提出书面意见。
人大常委会指定的工作机构应当会同有关人大专门委员会、人大常委会工作机构对书面意见进行研究，认为需要予以纠正的，由人大常委会办公厅（室）向制定机关提出纠正建议。
制定机关应当在收到纠正建议之日起四十五日内向人大常委会办公厅（室）书面反馈处理意见。
日数余量 · 「四十五日内」
-/
def check_74d45ed4ac3e_25 := remaining .day 45
theorem rule_74d45ed4ac3e_25 (used : Nat) :
    (∃ r : Int, check_74d45ed4ac3e_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_74d45ed4ac3e_25 .day 44, check_74d45ed4ac3e_25 .day 45, check_74d45ed4ac3e_25 .day 46, check_74d45ed4ac3e_25 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文
第二十九条　经人大常委会会议审议，认为规范性文件存在本条例第十四条所列情形之一的，应当依法予以纠正：
（一）人大常委会可以决定撤销规范性文件，也可以决定撤销规范性文件的部分内容；
（二）人大常委会可以要求本级人民政府撤销其工作部门的规范性文件；
（三）人大常委会可以要求制定机关修改、废止、清理规范性文件。
人大常委会决定撤销的，撤销决定应当向社会公布；人大常委会要求撤销或者修改、废止、清理规范性文件的，有关国家机关应当及时处理，并在处理结束后三十日内向人大常委会书面报告。
规范性文件被纠正后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。
日数余量 · 「三十日内」
-/
def check_74d45ed4ac3e_29 := remaining .day 30
theorem rule_74d45ed4ac3e_29 (used : Nat) :
    (∃ r : Int, check_74d45ed4ac3e_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_74d45ed4ac3e_29 .day 29, check_74d45ed4ac3e_29 .day 30, check_74d45ed4ac3e_29 .day 31, check_74d45ed4ac3e_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文
第三十一条　人大常委会指定的工作机构应当在规范性文件依申请审查工作结束后十日内，将审查结果告知提出审查要求或者审查建议的国家机关、社会组织、企业事业单位或者公民。
日数余量 · 「十日内」
-/
def check_74d45ed4ac3e_31 := remaining .day 10
theorem rule_74d45ed4ac3e_31 (used : Nat) :
    (∃ r : Int, check_74d45ed4ac3e_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_74d45ed4ac3e_31 .day 9, check_74d45ed4ac3e_31 .day 10, check_74d45ed4ac3e_31 .day 11, check_74d45ed4ac3e_31 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文
第十四条　县级以上地方人民政府及其有关部门可以建立跨行政区域固体废物污染环境的联防联控机制，开展固体废物污染环境防治行政执法、事故应急处置、生态环境损害赔偿等方面区域合作，协同推动固体废物污染环境防治工作。
接受省外转入固体废物的单位，应当依法具备主体资格和实际贮存、利用、处置能力，不得有下列行为：
（一）以利用名义进行处置；
（二）以利用或者处置名义长期贮存；
（三）以副产品、原料、燃料等名义接受固体废物。
禁止行为 · 「接受省外转入固体废物的单位，应当依法具备主体资格和实际贮存、利用、处置能力，不得有下列行为：」
-/
def check_6ab292aad60d_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6ab292aad60d_14 (x1 x2 x3 : Bool) :
    check_6ab292aad60d_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6ab292aad60d_14, and_assoc]
example : (check_6ab292aad60d_14 false false false, check_6ab292aad60d_14 false false true, check_6ab292aad60d_14 true false false) =
    (false, true, true) := by decide

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文
第二十一条　产生、收集、贮存、利用、处置工业固体废物的单位应当在终止或者搬迁之前将工业固体废物贮存、处置情况以及对相关设施、场所采取的污染防治措施等向所在地生态环境主管部门报告，并在终止或者搬迁后九十日内委托有资质的单位对原址土壤和地下水受破坏、污染的程度进行检测和评估。对原址土壤或者地下水造成破坏、污染的，应当进行生态修复或者治理，并将检测、评估结果以及修复或者治理情况报相关主管部门。
日数余量 · 「九十日内」
-/
def check_6ab292aad60d_21 := remaining .day 90
theorem rule_6ab292aad60d_21 (used : Nat) :
    (∃ r : Int, check_6ab292aad60d_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_6ab292aad60d_21 .day 89, check_6ab292aad60d_21 .day 90, check_6ab292aad60d_21 .day 91, check_6ab292aad60d_21 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文
第六十五条　违反本条例第四十六条第二款规定，工程施工单位或者委托的建筑垃圾处置单位未取得城市建筑垃圾处置核准，擅自进行运输、消纳或者利用、处置建筑垃圾的，由县级以上地方人民政府环境卫生主管部门责令改正，处十万元以上一百万元以下罚款，没收违法所得。
违反本条例第四十六条第四款规定，在非指定地点随意堆放建筑垃圾的，由县级以上地方人民政府环境卫生主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。个人在非指定地点随意堆放个人产生的建筑垃圾的，由县级以上地方人民政府环境卫生主管部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_6ab292aad60d_65 := inBand 10000000 100000000
theorem rule_6ab292aad60d_65 (fen : Nat) :
    check_6ab292aad60d_65 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_6ab292aad60d_65 9999999, check_6ab292aad60d_65 10000000, check_6ab292aad60d_65 100000000, check_6ab292aad60d_65 100000001) =
    (false, true, true, false) := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文
第五十条　用人单位克扣或者无故拖欠预备役人员和国防勤务人员在执行任务期间的工资、奖金和福利待遇的，由县级以上人力资源社会保障部门责令限期支付；逾期不支付的，责令用人单位按照应付金额百分之五十以上百分之一百以下的标准加付赔偿金，并处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_d3a595e3c30e_50 := inBand 500000 2000000
theorem rule_d3a595e3c30e_50 (fen : Nat) :
    check_d3a595e3c30e_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_d3a595e3c30e_50 499999, check_d3a595e3c30e_50 500000, check_d3a595e3c30e_50 2000000, check_d3a595e3c30e_50 2000001) =
    (false, true, true, false) := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文
第五十二条　企业事业单位有下列情形之一的，由县级以上地方人民政府责令限期改正；逾期不改的，强制其履行义务，处五万元以上二十万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）在承建的贯彻国防要求的建设项目中未按照国防要求和技术规范、标准进行设计或者施工、生产的；
（二）拒绝、拖延民用资源征用或者阻碍对被征用的民用资源进行改造的；
（三）未按照转产、扩大生产军品和维修保障任务的要求进行军品科研、生产和维修保障能力储备，或者未按照规定组建专业技术队伍的；
（四）拒绝或者故意延误军事订货的。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_d3a595e3c30e_52 := inBand 5000000 20000000
theorem rule_d3a595e3c30e_52 (fen : Nat) :
    check_d3a595e3c30e_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_d3a595e3c30e_52 4999999, check_d3a595e3c30e_52 5000000, check_d3a595e3c30e_52 20000000, check_d3a595e3c30e_52 20000001) =
    (false, true, true, false) := by decide

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文
第七条　《六十条》公布时起至1982年5月《国家建设征用土地条例》公布时止，全民所有制单位、城市集体所有制单位使用的原农民集体所有的土地，有下列情形之一的，属于国家所有：
（一）签订过土地转移等有关协议的；
（二）经县级以上人民政府批准使用的；
（三）进行过一定补偿或安置劳动力的；
（四）接受农民集体馈赠的；
（五）农村集体所有制单位转为全民所有制或城市集体所有制单位的。
任一情形 · 「《六十条》公布时起至1982年5月《国家建设征用土地条例》公布时止，全民所有制单位、城市集体所有制单位使用的原农民集体所有的土地，有下列情形之一的，属于国家所有：」
-/
def check_e799d3fb3980_7 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e799d3fb3980_7 (x1 x2 x3 x4 x5 : Bool) :
    check_e799d3fb3980_7 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e799d3fb3980_7, and_assoc]
example : (check_e799d3fb3980_7 false false false false false, check_e799d3fb3980_7 false false false false true, check_e799d3fb3980_7 true false false false false) =
    (false, true, true) := by decide

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文
第十八条　人民政府应当在接到申请书之日起七日内决定是否受理。
决定受理的，应当在决定受理之日起七日内将申请书副本发送被申请人，被申请人应当在收到申请书副本之日起十五日内提交答辩书和有关证据材料，逾期不提交答辩书的，不影响案件的处理。
决定不受理的，应当在决定不受理之日起七日内书面通知申请人，并说明理由；申请人对决定不受理不服的，可以依法向上一级人民政府申请复议或向人民法院提起诉讼。
日数余量 · 「十五日内」
-/
def check_e799d3fb3980_18 := remaining .day 15
theorem rule_e799d3fb3980_18 (used : Nat) :
    (∃ r : Int, check_e799d3fb3980_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e799d3fb3980_18 .day 14, check_e799d3fb3980_18 .day 15, check_e799d3fb3980_18 .day 16, check_e799d3fb3980_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文
第十九条　土地权属争议有下列情形之一的，不予受理：
（一）已经人民法院调解达成协议或判决的；
（二）已经上级人民政府处理的；
（三）法律、法规规定不予受理的其他情形。
任一情形 · 「土地权属争议有下列情形之一的，不予受理：」
-/
def check_e799d3fb3980_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e799d3fb3980_19 (x1 x2 x3 : Bool) :
    check_e799d3fb3980_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e799d3fb3980_19, and_assoc]
example : (check_e799d3fb3980_19 false false false, check_e799d3fb3980_19 false false true, check_e799d3fb3980_19 true false false) =
    (false, true, true) := by decide

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文
第十一条　有下列情形之一的，不予受理登记申请：
（一）申请登记的土地不在登记辖区内的；
（二）土地登记申请人没有合法身份证件的；
（三）土地权属来源不明的；
（四）申请文件不齐全或不符合规定的；
（五）其他按规定不能登记发证的。
任一情形 · 「有下列情形之一的，不予受理登记申请：」
-/
def check_2e6325da2d62_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2e6325da2d62_11 (x1 x2 x3 x4 x5 : Bool) :
    check_2e6325da2d62_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2e6325da2d62_11, and_assoc]
example : (check_2e6325da2d62_11 false false false false false, check_2e6325da2d62_11 false false false false true, check_2e6325da2d62_11 true false false false false) =
    (false, true, true) := by decide

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文
第十三条　有下列情形之一的，由登记部门直接登记：
（一）依法收回或以其他形式限定土地使用权的；
（二）因不可抗力造成土地灭失使划拨土地使用权灭失的；
（三）集体所有土地被依法征用的；
（四）尚未确定土地使用权的国有土地；
（五）土地使用期限届满，当事人未按期办理注销登记的；
（六）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，由登记部门直接登记：」
-/
def check_2e6325da2d62_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2e6325da2d62_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2e6325da2d62_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2e6325da2d62_13, and_assoc]
example : (check_2e6325da2d62_13 false false false false false false, check_2e6325da2d62_13 false false false false false true, check_2e6325da2d62_13 true false false false false false) =
    (false, true, true) := by decide

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文
第十六条　土地登记申请经审查符合规定条件的，登记部门应当在规定的期限内予以核准登记，确认其土地权利，发给土地权利证书；对不符合规定条件的，予以驳回登记申请，并书面通知申请人。
申请人对驳回登记申请不服的，可在接到通知书之日起十五日内向登记部门申请复核。
登记部门应当在收到复核申请书之日起十日内重新审查，并作出复核决定。申请人对登记部门的复核决定不服的，可以依法申请行政复议或向人民法院提起行政诉讼。
日数余量 · 「十五日内」
-/
def check_2e6325da2d62_16 := remaining .day 15
theorem rule_2e6325da2d62_16 (used : Nat) :
    (∃ r : Int, check_2e6325da2d62_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2e6325da2d62_16 .day 14, check_2e6325da2d62_16 .day 15, check_2e6325da2d62_16 .day 16, check_2e6325da2d62_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文
第二十七条　有下列情形之一的，必须向登记部门申请办理土地权属变更登记：
（一）土地使用权依法转让的；
（二）因赠与、继承、买卖、交换、分割、拆迁地上建筑物、其他附着物或以土地使用权作价入股等引起土地使用权转移的；
（三）因机构调整、企业兼并、分立或新设股份制企业等涉及土地使用权转移、合并或分割的；
（四）农地调整、交换引起土地所有权变更的；
（五）依法强制性转移土地所有权或使用权的；
（六）因处分抵押的土地使用权而发生土地权属转移的；
（七）因其他原因发生土地权属变更的。
任一情形 · 「有下列情形之一的，必须向登记部门申请办理土地权属变更登记：」
-/
def check_2e6325da2d62_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2e6325da2d62_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2e6325da2d62_27 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2e6325da2d62_27, and_assoc]
example : (check_2e6325da2d62_27 false false false false false false false, check_2e6325da2d62_27 false false false false false false true, check_2e6325da2d62_27 true false false false false false false) =
    (false, true, true) := by decide

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文
第四十一条　有下列情形之一的，当事人所取得的土地权利证书无效，由登记部门撤销核准登记，并可处以二千元至二万元的罚款：
（一）申请土地登记时，故意隐瞒真实情况或弄虚作假使土地权利证书记载内容失真的；
（二）擅自涂改土地权利证书或其他有关图件、证明文件的；
（三）虚报灭失或遗失而获补发土地权利证书的；
（四）用非法手段申领或换领土地权利证书的；
（五）未按注册登记的用途使用土地，经责令拒不改正的；
（六）其他违法用地被强制没收土地所有权或收回土地使用权，拒缴土地权利证书，并利用土地权利证书继续非法行使权力的。
任一情形 · 「有下列情形之一的，当事人所取得的土地权利证书无效，由登记部门撤销核准登记，并可处以二千元至二万元的罚款：」
-/
def check_2e6325da2d62_41 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2e6325da2d62_41 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2e6325da2d62_41 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2e6325da2d62_41, and_assoc]
example : (check_2e6325da2d62_41 false false false false false false, check_2e6325da2d62_41 false false false false false true, check_2e6325da2d62_41 true false false false false false) =
    (false, true, true) := by decide

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文
第十八条　土地违法案件的立案，应当符合下列条件：
（一）有明确的行为人；
（二）有违反土地法律、法规的事实；
（三）依照土地法规应追究法律责任的；
（四）属于本部门管辖的。
全部条件 · 「土地违法案件的立案，应当符合下列条件：」
-/
def check_358088361cfc_18 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_358088361cfc_18 (x1 x2 x3 x4 : Bool) :
    check_358088361cfc_18 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_358088361cfc_18, and_assoc]
example : (check_358088361cfc_18 true true true true, check_358088361cfc_18 true true true false, check_358088361cfc_18 false true true true) =
    (true, false, false) := by decide

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文
第三十七条　土地所有权人拟出让、出租集体经营性建设用地的，应当书面告知设区的市、县（市、区）人民政府自然资源主管部门，并提供土地所有权证明、集体经济组织或者村民代表会议民主决策形成的入市决议等材料；自然资源主管部门应当会同发展改革、生态环境等部门提出规划条件、产业准入和生态环境保护要求。
土地所有权人应当依据规划条件、产业准入和生态环境保护要求等，编制集体经营性建设用地出让、出租方案，经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表的同意，形成书面意见，并在法定期限内报设区的市、县（市、区）人民政府；设区的市、县（市、区）人民政府应当在收到方案后五个工作日内提出意见。土地所有权人应当严格按照政府的意见完善出让、出租方案，出让、出租方案由自然资源主管部门依法以公开方式组织实施。
工作日数余量 · 「五个工作日内」
-/
def check_a6764ba02342_37 := remaining .workday 5
theorem rule_a6764ba02342_37 (used : Nat) :
    (∃ r : Int, check_a6764ba02342_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_a6764ba02342_37 .workday 4, check_a6764ba02342_37 .workday 5, check_a6764ba02342_37 .workday 6, check_a6764ba02342_37 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文
第四十五条　违反本条例第三十九条第一款、第四十条规定，有下列情形之一的，由省、设区的市人民政府生态环境主管部门责令改正；拒不改正的，处五千元以上二万元以下的罚款；情节严重的，处二万元以上十万元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚；造成损失的，依法承担赔偿责任：
（一）拒不配合有关部门开展土壤污染状况普查、详查、监测的；
（二）破坏或者阻挠土壤污染状况调查、风险评估、风险管控和修复等活动的；
（三）损毁、移动、侵占土壤污染状况标志、标识的。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_6460a94dc013_45 := inBand 500000 2000000
theorem rule_6460a94dc013_45 (fen : Nat) :
    check_6460a94dc013_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_6460a94dc013_45 499999, check_6460a94dc013_45 500000, check_6460a94dc013_45 2000000, check_6460a94dc013_45 2000001) =
    (false, true, true, false) := by decide

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文
第四十六条　违反本条例第三十九条第二款规定，土壤污染责任人拒不配合土地使用权人开展土壤污染状况调查，或者不如实提供相关资料的，由省、设区的市人民政府生态环境主管部门责令改正；拒不改正的，处五千元以上二万元以下的罚款；情节严重的，处二万元以上十万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_6460a94dc013_46 := inBand 500000 2000000
theorem rule_6460a94dc013_46 (fen : Nat) :
    check_6460a94dc013_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_6460a94dc013_46 499999, check_6460a94dc013_46 500000, check_6460a94dc013_46 2000000, check_6460a94dc013_46 2000001) =
    (false, true, true, false) := by decide

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文
第四十一条　违反本条例第十四条规定，擅自设立地方金融组织或者非法从事、变相从事地方金融组织业务的，由地方金融监管部门责令停止相关业务，没收违法所得，处五十万元以上一百万元以下罚款。
地方金融组织违反本条例第十七条第一款规定的，由地方金融监管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_1559be5bd051_41 := inBand 50000000 100000000
theorem rule_1559be5bd051_41 (fen : Nat) :
    check_1559be5bd051_41 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_1559be5bd051_41 49999999, check_1559be5bd051_41 50000000, check_1559be5bd051_41 100000000, check_1559be5bd051_41 100000001) =
    (false, true, true, false) := by decide

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文
第四十二条　地方金融组织违反本条例第二十条第一款规定情形之一的，由地方金融监管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_1559be5bd051_42 := inBand 5000000 10000000
theorem rule_1559be5bd051_42 (fen : Nat) :
    check_1559be5bd051_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_1559be5bd051_42 4999999, check_1559be5bd051_42 5000000, check_1559be5bd051_42 10000000, check_1559be5bd051_42 10000001) =
    (false, true, true, false) := by decide

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文
第四十三条　地方金融组织违反本条例规定，有下列情形之一的，由地方金融监管部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款；情节严重的，责令停业整顿：
（一）未建立相关业务规则和管理制度的；
（二）未按照规定报送相关文件和资料的；
（三）未报告其发生的重大风险事件。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_1559be5bd051_43 := inBand 5000000 20000000
theorem rule_1559be5bd051_43 (fen : Nat) :
    check_1559be5bd051_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_1559be5bd051_43 4999999, check_1559be5bd051_43 5000000, check_1559be5bd051_43 20000000, check_1559be5bd051_43 20000001) =
    (false, true, true, false) := by decide

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文
第四十四条　地方金融组织违反本条例规定，涂改、倒卖、出借、出租经营许可证或者批准文件的，处五万元以上二十万元以下罚款；情节严重的，依法吊销经营许可证。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_1559be5bd051_44 := inBand 5000000 20000000
theorem rule_1559be5bd051_44 (fen : Nat) :
    check_1559be5bd051_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_1559be5bd051_44 4999999, check_1559be5bd051_44 5000000, check_1559be5bd051_44 20000000, check_1559be5bd051_44 20000001) =
    (false, true, true, false) := by decide

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文
第四十五条　地方金融组织违反本条例规定，妨碍地方金融监管部门履行职责，拒绝、阻挠监督检查或者转移相关材料的，由地方金融监管部门责令改正；情节严重的，处二十万元以上五十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_1559be5bd051_45 := inBand 20000000 50000000
theorem rule_1559be5bd051_45 (fen : Nat) :
    check_1559be5bd051_45 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_1559be5bd051_45 19999999, check_1559be5bd051_45 20000000, check_1559be5bd051_45 50000000, check_1559be5bd051_45 50000001) =
    (false, true, true, false) := by decide

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文
第五十一条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_1559be5bd051_51 := reached 20220801
theorem rule_1559be5bd051_51 (d : Nat) (h : check_1559be5bd051_51 d) (later : Nat) (le : d ≤ later) :
    check_1559be5bd051_51 later := reached_later h le
example : ¬ check_1559be5bd051_51 20220731 ∧ check_1559be5bd051_51 20220801 := by
  unfold check_1559be5bd051_51 reached
  decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文
第二十七条　城镇供水设施建设项目在设计阶段，建设单位应当就项目的供水模式（含二次供水方式）、供水规模、市政供水压力、管材标准、铺设要求、水表安装位置等征询供水单位意见，供水单位应当于十日内予以答复。
日数余量 · 「十日内」
-/
def check_0188c5294eeb_27 := remaining .day 10
theorem rule_0188c5294eeb_27 (used : Nat) :
    (∃ r : Int, check_0188c5294eeb_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_0188c5294eeb_27 .day 9, check_0188c5294eeb_27 .day 10, check_0188c5294eeb_27 .day 11, check_0188c5294eeb_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文
第五十七条　用户申请用水、暂停用水或者恢复用水、增加用水容量、改变用水性质以及更名过户的，应当提出书面申请；供水单位应当在接到申请之日起七个工作日内作出书面答复；逾期不答复的，视为同意并及时办理。
工作日数余量 · 「七个工作日内」
-/
def check_0188c5294eeb_57 := remaining .workday 7
theorem rule_0188c5294eeb_57 (used : Nat) :
    (∃ r : Int, check_0188c5294eeb_57 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_0188c5294eeb_57 .workday 6, check_0188c5294eeb_57 .workday 7, check_0188c5294eeb_57 .workday 8, check_0188c5294eeb_57 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文
第六十一条　违反本条例规定，城镇供水单位有下列行为之一的，由县级以上地方人民政府城镇供水主管部门责令限期改正，处三万元以上十万元以下罚款：
（一）供水管网压力不符合国家及本省规定的标准；
（二）未按照规定对供水设施进行清洗、消毒的；
（三）新建、改造项目使用不符合标准的供水设备、管材、配件的；
（四）未履行通知义务擅自停止供水或者在供水设施发生故障后未及时抢修的；
（五）未按照规定开展水质检测工作的。
任一情形 · 「违反本条例规定，城镇供水单位有下列行为之一的，由县级以上地方人民政府城镇供水主管部门责令限期改正，处三万元以上十万元以下罚款：」
-/
def check_0188c5294eeb_61 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0188c5294eeb_61 (x1 x2 x3 x4 x5 : Bool) :
    check_0188c5294eeb_61 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0188c5294eeb_61, and_assoc]
example : (check_0188c5294eeb_61 false false false false false, check_0188c5294eeb_61 false false false false true, check_0188c5294eeb_61 true false false false false) =
    (false, true, true) := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文
第六十二条　违反本条例规定，城乡供水单位供水水质不符合国家和地方生活饮用水标准的，由县级以上地方人民政府卫生主管部门责令限期改正，并处一万元以上十万元以下罚款；造成损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_0188c5294eeb_62 := inBand 1000000 10000000
theorem rule_0188c5294eeb_62 (fen : Nat) :
    check_0188c5294eeb_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0188c5294eeb_62 999999, check_0188c5294eeb_62 1000000, check_0188c5294eeb_62 10000000, check_0188c5294eeb_62 10000001) =
    (false, true, true, false) := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文
第六十三条　违反本条例规定，有下列行为之一的，由县级以上地方人民政府城乡供水主管部门责令改正，处一万元以上五万元以下罚款：
（一）擅自将自建供水设施管网系统与城乡公共供水管网系统连接的；
（二）在城乡供水设施上直接装泵抽水或者安装影响正常供水的其他设施的；
（三）在规定的城乡公共供水管道及其附属设施的安全保护范围内进行危害供水设施安全活动的；
（四）转供城乡公共供水的；
（五）擅自拆除、改装或者迁移城乡供水设施的。
有前款第（一）项、第（三）项、第（四）项、第（五）项所列行为之一，情节严重的，依法在一定时间内停止供水。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0188c5294eeb_63 := inBand 1000000 5000000
theorem rule_0188c5294eeb_63 (fen : Nat) :
    check_0188c5294eeb_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0188c5294eeb_63 999999, check_0188c5294eeb_63 1000000, check_0188c5294eeb_63 5000000, check_0188c5294eeb_63 5000001) =
    (false, true, true, false) := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文
第六十四条　违反本条例规定，产生或者使用有毒有害物质的单位将其生产用水管网系统与城乡公共供水管网系统直接连接的，由县级以上地方人民政府城乡供水主管部门责令停止违法行为,限期采取补救措施，处十万元以上五十万元以下罚款。情节严重的，立即停止供水，构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_0188c5294eeb_64 := inBand 10000000 50000000
theorem rule_0188c5294eeb_64 (fen : Nat) :
    check_0188c5294eeb_64 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_0188c5294eeb_64 9999999, check_0188c5294eeb_64 10000000, check_0188c5294eeb_64 50000000, check_0188c5294eeb_64 50000001) =
    (false, true, true, false) := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文
第六十五条　违反本条例规定，供水单位无正当理由拒绝受理用水申请或者供水，擅自中止供水或者限水的，或者擅自增设供水条件的，由县级以上地方人民政府城乡供水主管部门责令限期改正；逾期不改正的，处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_0188c5294eeb_65 := inBand 300000 1000000
theorem rule_0188c5294eeb_65 (fen : Nat) :
    check_0188c5294eeb_65 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_0188c5294eeb_65 299999, check_0188c5294eeb_65 300000, check_0188c5294eeb_65 1000000, check_0188c5294eeb_65 1000001) =
    (false, true, true, false) := by decide

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文
第六十五条　违反本条例第二十六条第一款规定，擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾的，由设区的市、县（市、区）人民政府城乡生活垃圾监督管理部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾的，由城乡生活垃圾监督管理部门责令改正，处一百元以上一千元以下的罚款。
未在指定的地点分类投放生活垃圾的，由城乡生活垃圾监督管理部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处二百元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_d29a035b8004_65 := inBand 10000000 100000000
theorem rule_d29a035b8004_65 (fen : Nat) :
    check_d29a035b8004_65 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_d29a035b8004_65 9999999, check_d29a035b8004_65 10000000, check_d29a035b8004_65 100000000, check_d29a035b8004_65 100000001) =
    (false, true, true, false) := by decide

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文
第六十六条　违反本条例第二十八条第一款规定，未将大件废弃家具交由收集、运输单位处理的，由设区的市、县（市、区）人民政府城乡生活垃圾监督管理部门责令限期改正，逾期不改正的，对单位处五千元以上五万元以下的罚款，对个人处二百元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_d29a035b8004_66 := inBand 500000 5000000
theorem rule_d29a035b8004_66 (fen : Nat) :
    check_d29a035b8004_66 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d29a035b8004_66 499999, check_d29a035b8004_66 500000, check_d29a035b8004_66 5000000, check_d29a035b8004_66 5000001) =
    (false, true, true, false) := by decide

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文
第六十七条　违反本条例第三十一条第一款规定，生活垃圾分类投放管理责任人未履行工作责任的，由设区的市、县（市、区）人民政府城乡生活垃圾监督管理部门责令限期改正；逾期不改正的，对单位处一千元以上五千元以下的罚款，对个人处二百元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_d29a035b8004_67 := inBand 100000 500000
theorem rule_d29a035b8004_67 (fen : Nat) :
    check_d29a035b8004_67 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_d29a035b8004_67 99999, check_d29a035b8004_67 100000, check_d29a035b8004_67 500000, check_d29a035b8004_67 500001) =
    (false, true, true, false) := by decide

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文
第六十八条　违反本条例第四十条第二项规定，未按照各项工程技术规范、操作规程处置生活垃圾或者处理废水、废气、废渣的，由设区的市、县（市、区）人民政府城乡生活垃圾监督管理部门责令停止违法行为，限期改正，处三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_d29a035b8004_68 := inBand 3000000 10000000
theorem rule_d29a035b8004_68 (fen : Nat) :
    check_d29a035b8004_68 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_d29a035b8004_68 2999999, check_d29a035b8004_68 3000000, check_d29a035b8004_68 10000000, check_d29a035b8004_68 10000001) =
    (false, true, true, false) := by decide

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文
第二十一条　禁止下列损害城市园林绿化的行为：
（一）剥、削树皮和挖树根；
（二）利用树木搭棚、架设线路和拉直钢筋；
（三）掐花摘果、折枝；
（四）在树木上刻字、打钉和栓系牲畜；
（五）在距离树木二米以内挖土、挖坑和挖窑；
（六）损坏草坪、花坛和绿篱；
（七）在公共绿地和道路两侧绿篱内设置营业摊点；
（八）在公共绿地和风景林地内倾倒废弃物、放牧、采石、挖土和其他有害绿地的行为；
（九）破坏城市园林设施。
禁止行为 · 「禁止下列损害城市园林绿化的行为：」
-/
def check_437065f75dd8_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_437065f75dd8_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_437065f75dd8_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_437065f75dd8_21, and_assoc]
example : (check_437065f75dd8_21 false false false false false false false false false, check_437065f75dd8_21 false false false false false false false false true, check_437065f75dd8_21 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文
第十条　城建监察大队有权依照城建管理法规对下列行为作出行政处罚决定：
（一）未经有关行政主管部门批准，在城市规划区内挖取沙、石、土的；
（二）损坏城市规划区内公共交通、供气、供热、供水、排水等公用设施，或未经市政工程设施行政主管部门批准挖掘城市道路或损坏其附属设施的；
（三）侵占现有园林绿地，或未经园林绿化行政主管部门批准砍伐、移植、非正常修剪城市树木的；
（四）未经市容环境卫生行政主管部门批准，设置影响市容的户外广告，或占用道路和公共场所摆摊设点、堆放物料的；
（五）不按指定地点卸倒建筑垃圾、工程渣土，或交通工具在市内运行，造成泄漏、遗撒，或乱倒垃圾粪便、随地吐痰便溺、焚烧树叶以及在建筑物、构筑物、其他设施和树干上涂写、刻画、张贴的。
城建监察大队必须在作出行政处罚决定之时起２４小时内报相关的同级城建专业行政主管部门备案。城建专业行政主管部门对处罚不当的决定，在接到报备案之日起三日内有权予以变更或撤销，城建监察大队必须执行。
日数余量 · 「三日内」
-/
def check_f3cf5c86687a_10 := remaining .day 3
theorem rule_f3cf5c86687a_10 (used : Nat) :
    (∃ r : Int, check_f3cf5c86687a_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f3cf5c86687a_10 .day 2, check_f3cf5c86687a_10 .day 3, check_f3cf5c86687a_10 .day 4, check_f3cf5c86687a_10 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文
第十三条　对房屋产权登记申请有异议的，异议人应当在公告的有效限期内向登记部门提交异议书和证据；登记部门应暂缓登记，并在异议人提出异议之日起五日内书面通知申请人。
申请人应在收到登记部门书面通知之日起十五日内，书面答复登记部门。登记部门经调查核实，认为异议成立的，应当作出不予登记的决定；认为异议不成立的，应当驳回异议，并在申请人书面答复登记部门之日起五日内书面通知异议人。
日数余量 · 「十五日内」
-/
def check_ce545c71258e_13 := remaining .day 15
theorem rule_ce545c71258e_13 (used : Nat) :
    (∃ r : Int, check_ce545c71258e_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ce545c71258e_13 .day 14, check_ce545c71258e_13 .day 15, check_ce545c71258e_13 .day 16, check_ce545c71258e_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文
第十四条　登记部门受理申请后，发现有下列情形之一的，应当在受理登记申请之日起三十日内作出不予登记的决定，并书面通知申请人：
(一)房屋权属或者房屋占用的土地使用权争议尚未解决的；
(二)属于违法建筑或者临时建筑的；
(三)转让房地产不能提供完税凭证的；
(四)不能提供有效的房屋权属证明的；
(五)法律、法规规定的其他情形。
任一情形 · 「登记部门受理申请后，发现有下列情形之一的，应当在受理登记申请之日起三十日内作出不予登记的决定，并书面通知申请人：」
-/
def check_ce545c71258e_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ce545c71258e_14 (x1 x2 x3 x4 x5 : Bool) :
    check_ce545c71258e_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ce545c71258e_14, and_assoc]
example : (check_ce545c71258e_14 false false false false false, check_ce545c71258e_14 false false false false true, check_ce545c71258e_14 true false false false false) =
    (false, true, true) := by decide

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文
第十五条　登记部门受理申请后，发现有下列情形之一的，应当在受理登记申请之日起三十日内作出暂缓登记的决定，并书面通知申请人：
(一)按照规定需补办手续的；
(二)拆迁公告发布后进行房屋产权转移、变更，设定抵押、典当的；
(三)法律、法规规定应予暂缓登记的其他情形。
任一情形 · 「登记部门受理申请后，发现有下列情形之一的，应当在受理登记申请之日起三十日内作出暂缓登记的决定，并书面通知申请人：」
-/
def check_ce545c71258e_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ce545c71258e_15 (x1 x2 x3 : Bool) :
    check_ce545c71258e_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ce545c71258e_15, and_assoc]
example : (check_ce545c71258e_15 false false false, check_ce545c71258e_15 false false true, check_ce545c71258e_15 true false false) =
    (false, true, true) := by decide

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文
第二十一条　单位新建的非商品房屋，应当自房屋交付使用之日起九十日内持下列文件向登记部门申请房屋所有权初始登记：
(一)用地证明文件或者土地使用权证；
(二)建设用地规划许可证；
(三)建设工程规划许可证；
(四)施工许可证；
(五)竣工验收合格证书；
(六)竣工总平面图和分层平面图；
(七)法律、法规规定的其他有关证明文件。
新建拆迁安置房、商品房，拆迁人或者房地产开发企业应当在房屋竣工验收之日起三十日内持前款规定文件向登记部门申请房屋初始预登记。
个人新建的房屋，应当自交付使用之日起九十日内提交建房用地证明和规划、建设部门的有关批准文件，向登记部门申请房屋所有权初始登记。
按住房制度改革规定，由单位与个人集资建设、合作建设的房屋，申请房屋所有权登记时，还应提交县级以上人民政府住房制度改革领导机构出具的产权核定意见。
日数余量 · 「自房屋交付使用之日起九十日内」
-/
def check_ce545c71258e_21 := remaining .day 90
theorem rule_ce545c71258e_21 (used : Nat) :
    (∃ r : Int, check_ce545c71258e_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_ce545c71258e_21 .day 89, check_ce545c71258e_21 .day 90, check_ce545c71258e_21 .day 91, check_ce545c71258e_21 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文
第二十三条　经初始登记的房屋有下列情形之一的，当事人应当自合同、协议签订或者有关法律文件生效之日起三十日内，申请房屋权属变更登记：
(一)房屋买卖、交换、赠与、继承、分割的；
(二)因生效的调解、判决、仲裁裁决、行政决定引起房屋权属转移的；
(三)机构调整、企业兼并或者分立等发生房屋权属转移的；
(四)以房地产投资入股，成立企业法人的；
(五)法律、法规规定的其他情形。
申请房屋权属变更登记，应当提交房屋产权证书以及与房屋权属转移有关的合同、协议、证明文件、法院判决、行政决定、勘测报告或者其他法律文件。
日数余量 · 「自合同、协议签订或者有关法律文件生效之日起三十日内」
-/
def check_ce545c71258e_23 := remaining .day 30
theorem rule_ce545c71258e_23 (used : Nat) :
    (∃ r : Int, check_ce545c71258e_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ce545c71258e_23 .day 29, check_ce545c71258e_23 .day 30, check_ce545c71258e_23 .day 31, check_ce545c71258e_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文
第二十五条　经初始登记的房屋有下列情形之一的，产权人应当自事实发生之日起三十日内，申请房屋产权内容变更登记：
(一)房屋门牌号码、结构、用途发生变化的；
(二)产权人名称发生变化的；
(三)房屋面积增加或者减少的；
(四)法律、法规规定的其他情形。
申请房屋产权内容变更登记，应当提交房屋产权证书以及与变更事实相关的证明文件。
日数余量 · 「自事实发生之日起三十日内」
-/
def check_ce545c71258e_25 := remaining .day 30
theorem rule_ce545c71258e_25 (used : Nat) :
    (∃ r : Int, check_ce545c71258e_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ce545c71258e_25 .day 29, check_ce545c71258e_25 .day 30, check_ce545c71258e_25 .day 31, check_ce545c71258e_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文
第二十七条　有下列情形之一的，登记部门可以直接予以注销登记：
(一)申报不实，骗取房屋产权证书的；
(二)涂改房屋产权证书的；
(三)产权人未按本条例第二十六条规定办理注销登记的；
(四)房屋依法发生强制性转移，原产权人未在规定期限内办理注销登记的；
(五)依法应当注销登记的其他情形。
按前款规定直接予以注销登记的，登记部门应当在十日内书面通知当事人，限期缴回房屋产权证书；当事人在限期内缴回房屋产权证书的，经核实后，发给注销凭证；当事人未在限期内缴回房屋产权证书的，登记部门可登报公告该房屋产权证书作废。
日数余量 · 「十日内」
-/
def check_ce545c71258e_27 := remaining .day 10
theorem rule_ce545c71258e_27 (used : Nat) :
    (∃ r : Int, check_ce545c71258e_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ce545c71258e_27 .day 9, check_ce545c71258e_27 .day 10, check_ce545c71258e_27 .day 11, check_ce545c71258e_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文
第三十条　下列房屋产权有关文件，当事人应当在合同签订之日起三十日内，持房屋产权证书和有关合同向登记部门办理备案登记；未经备案登记，不得对抗善意第三人：
(一)房屋预售合同及其变更合同；
(二)房屋租赁合同及其变更合同；
(三)房屋典当合同及其变更合同；
(四)当事人认为有必要备案登记而登记部门准予备案登记的房屋其他产权文件。
日数余量 · 「三十日内」
-/
def check_ce545c71258e_30 := remaining .day 30
theorem rule_ce545c71258e_30 (used : Nat) :
    (∃ r : Int, check_ce545c71258e_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ce545c71258e_30 .day 29, check_ce545c71258e_30 .day 30, check_ce545c71258e_30 .day 31, check_ce545c71258e_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文
第三十一条　用隐瞒、欺骗等不正当手段骗取房屋产权证书的，由登记部门注销房屋产权证书，并对当事人处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_ce545c71258e_31 := inBand 100000 1000000
theorem rule_ce545c71258e_31 (fen : Nat) :
    check_ce545c71258e_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_ce545c71258e_31 99999, check_ce545c71258e_31 100000, check_ce545c71258e_31 1000000, check_ce545c71258e_31 1000001) =
    (false, true, true, false) := by decide

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文
第三十二条　伪造、变造、买卖房屋产权证书的，由登记部门收缴房屋产权证书，没收违法所得，并处以一万元以上五万元以下的罚款；构成犯罪的，由司法机关依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_ce545c71258e_32 := inBand 1000000 5000000
theorem rule_ce545c71258e_32 (fen : Nat) :
    check_ce545c71258e_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ce545c71258e_32 999999, check_ce545c71258e_32 1000000, check_ce545c71258e_32 5000000, check_ce545c71258e_32 5000001) =
    (false, true, true, false) := by decide

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文
第六十三条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_9f21feb486e4_63 := reached 20180101
theorem rule_9f21feb486e4_63 (d : Nat) (h : check_9f21feb486e4_63 d) (later : Nat) (le : d ≤ later) :
    check_9f21feb486e4_63 later := reached_later h le
example : ¬ check_9f21feb486e4_63 20171231 ∧ check_9f21feb486e4_63 20180101 := by
  unfold check_9f21feb486e4_63 reached
  decide

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文
第七十二条　违反本条例规定，有下列行为之一的，由省、设区的市人民政府生态环境主管部门或其派出机构责令改正，并处二万元以上二十万元以下罚款；拒不改正的，责令停产整治：
（一）污染防治设施损坏未及时修复的；
（二）违反操作规程致使污染防治设施不能正常发挥作用，存在过失责任的。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_451fcd34a361_72 := inBand 2000000 20000000
theorem rule_451fcd34a361_72 (fen : Nat) :
    check_451fcd34a361_72 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_451fcd34a361_72 1999999, check_451fcd34a361_72 2000000, check_451fcd34a361_72 20000000, check_451fcd34a361_72 20000001) =
    (false, true, true, false) := by decide

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文
第七十三条　违反本条例规定，有下列行为之一的，由省、设区的市人民政府生态环境主管部门或其派出机构责令改正，并处二万元以上五万元以下罚款；情节较重的，处五万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款；拒不改正的，责令停产整治：
（一）产生含挥发性有机物废气的生产和服务活动，未在密闭空间或者设备中进行，未按照规定安装、使用污染防治设施，或者未采取减少废气排放措施的；
（二）石油、化工以及其他生产和使用有机溶剂的企业，未采取措施对管道、设备进行日常维护、维修，减少物料泄漏或者未及时收集处理泄漏物料的；
（三）储油库、加油站和油罐车等，未按照国家规定安装并正常使用油气回收装置的；
（四）存在其他违法排放挥发性有机物行为，依法应当处罚的情形。
违反本条例规定，在人口集中地区从事露天喷漆、喷涂、喷砂、制作玻璃钢以及其他散发有毒有害气体的作业的，由县级以上地方人民政府确定的监督管理部门责令改正；拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_451fcd34a361_73 := inBand 2000000 5000000
theorem rule_451fcd34a361_73 (fen : Nat) :
    check_451fcd34a361_73 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_451fcd34a361_73 1999999, check_451fcd34a361_73 2000000, check_451fcd34a361_73 5000000, check_451fcd34a361_73 5000001) =
    (false, true, true, false) := by decide

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文
第七十四条　违反本条例规定，建设项目监理单位有下列情形之一的，由县级以上地方人民政府有关主管部门按照职责责令限期改正，处二千元以上二万元以下罚款：
（一）未将扬尘污染防治纳入工程监理内容；
（二）对发现的扬尘污染行为，未及时要求施工单位立即改正的；
（三）对不立即整改，未及时报告有关主管部门的。
任一情形 · 「违反本条例规定，建设项目监理单位有下列情形之一的，由县级以上地方人民政府有关主管部门按照职责责令限期改正，处二千元以上二万元以下罚款：」
-/
def check_451fcd34a361_74 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_451fcd34a361_74 (x1 x2 x3 : Bool) :
    check_451fcd34a361_74 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_451fcd34a361_74, and_assoc]
example : (check_451fcd34a361_74 false false false, check_451fcd34a361_74 false false true, check_451fcd34a361_74 true false false) =
    (false, true, true) := by decide

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文
第七十五条　违反本条例规定，港口码头的物料堆放场未采取有效措施防治扬尘污染的，由县级以上地方人民政府交通运输（港口）主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_451fcd34a361_75 := inBand 1000000 10000000
theorem rule_451fcd34a361_75 (fen : Nat) :
    check_451fcd34a361_75 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_451fcd34a361_75 999999, check_451fcd34a361_75 1000000, check_451fcd34a361_75 10000000, check_451fcd34a361_75 10000001) =
    (false, true, true, false) := by decide

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文
第七十八条　违反本条例规定，在配套设立专用烟道的居民住宅楼等非商用建筑、商住综合楼内，个人和有关单位封堵、改变专用烟道直接向大气排放油烟的，由县级以上地方人民政府确定的监督管理部门责令改正；拒不改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_451fcd34a361_78 := inBand 500000 5000000
theorem rule_451fcd34a361_78 (fen : Nat) :
    check_451fcd34a361_78 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_451fcd34a361_78 499999, check_451fcd34a361_78 500000, check_451fcd34a361_78 5000000, check_451fcd34a361_78 5000001) =
    (false, true, true, false) := by decide

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文
第七十九条　违反本条例规定，露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，由县级人民政府确定的监督管理部门责令改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款。在禁止区域露天焚烧秸秆、落叶等产生烟尘污染的，由县级以上地方人民政府确定的监督管理部门责令改正，并可以处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_451fcd34a361_79 := inBand 1000000 10000000
theorem rule_451fcd34a361_79 (fen : Nat) :
    check_451fcd34a361_79 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_451fcd34a361_79 999999, check_451fcd34a361_79 1000000, check_451fcd34a361_79 10000000, check_451fcd34a361_79 10000001) =
    (false, true, true, false) := by decide

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文
第八十条　违反本条例规定，有关企业事业单位和其他生产经营者在污染天气拒不执行当地人民政府采取的调峰错峰生产或限产停产应急措施的，由县级以上地方人民政府确定的监督管理部门责令改正，拒不改正的处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_451fcd34a361_80 := inBand 2000000 10000000
theorem rule_451fcd34a361_80 (fen : Nat) :
    check_451fcd34a361_80 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_451fcd34a361_80 1999999, check_451fcd34a361_80 2000000, check_451fcd34a361_80 10000000, check_451fcd34a361_80 10000001) =
    (false, true, true, false) := by decide

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文
第九条　单位应当在依法成立之日起三十日内，向受社会保障主管部门委托的主管地方税务机关办理失业保险登记。
单位变更、终止的，应当在变更、终止之日起十日内，向受社会保障主管部门委托的主管地方税务机关办理变更、注销登记。单位招用、辞退、裁减人员的，应当在建立、解除或者终止劳动关系之日起三日内办妥相应的变更手续。
日数余量 · 「三十日内」
-/
def check_0bf2f3cfdc27_9 := remaining .day 30
theorem rule_0bf2f3cfdc27_9 (used : Nat) :
    (∃ r : Int, check_0bf2f3cfdc27_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0bf2f3cfdc27_9 .day 29, check_0bf2f3cfdc27_9 .day 30, check_0bf2f3cfdc27_9 .day 31, check_0bf2f3cfdc27_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文
第十七条　失业保险经办机构应当在五日内对领取者及其单位提供的材料进行审核，并将审核结果告知本人。其中，对领取生活补助费的，应当在三日内办结审核手续。
但有特殊情况的，经失业保险经办机构负责人批准，前款规定的审核时限可以延长五日。
日数余量 · 「五日内」
-/
def check_0bf2f3cfdc27_17 := remaining .day 5
theorem rule_0bf2f3cfdc27_17 (used : Nat) :
    (∃ r : Int, check_0bf2f3cfdc27_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_0bf2f3cfdc27_17 .day 4, check_0bf2f3cfdc27_17 .day 5, check_0bf2f3cfdc27_17 .day 6, check_0bf2f3cfdc27_17 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文
第三十三条　单位违反本条例规定，具有下列情形之一的，由县级以上地方人民政府社会保障主管部门给予警告，责令限期改正；逾期不改正的，对直接负责的主管人员和其他有关的责任人员处五百元以上二千元以下的罚款；属于国家工作人员的，还应当由所在单位或者有关单位依法给予处分:
（一）在与职工解除或者终止劳动关系时，未按规定书面告知其享有失业保险待遇权利，或者未出具解除或者终止劳动关系证明的；
（二）未按规定公布本单位失业保险费缴纳情况，或者未及时向提出查询要求的职工提供失业保险费缴纳情况的。
前款所列行为属单位负责人故意指使的，对单位负责人处二千元以上一万元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_0bf2f3cfdc27_33 := inBand 50000 200000
theorem rule_0bf2f3cfdc27_33 (fen : Nat) :
    check_0bf2f3cfdc27_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_0bf2f3cfdc27_33 49999, check_0bf2f3cfdc27_33 50000, check_0bf2f3cfdc27_33 200000, check_0bf2f3cfdc27_33 200001) =
    (false, true, true, false) := by decide

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文
第五十九条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_b5496b09eb24_59 := reached 20260901
theorem rule_b5496b09eb24_59 (d : Nat) (h : check_b5496b09eb24_59 d) (later : Nat) (le : d ≤ later) :
    check_b5496b09eb24_59 later := reached_later h le
example : ¬ check_b5496b09eb24_59 20260831 ∧ check_b5496b09eb24_59 20260901 := by
  unfold check_b5496b09eb24_59 reached
  decide

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文
第六十七条　生产经营单位违反本条例第十一条第十项、第十四条、第二十一条、第二十三条、第二十六条规定，有下列行为之一的，责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款：
（一）将业务委托给不具备相应生产经营资质的单位或者个人；
（二）未按照规定提取和使用安全生产费用的；
（三）未制定生产安全事故隐患排查整改方案的；
（四）未落实治理事故隐患的措施、责任、资金、时限、应急预案的；
（五）未按照规定采取安全防范措施的。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_9fd29a9da5cc_67 := inBand 10000000 20000000
theorem rule_9fd29a9da5cc_67 (fen : Nat) :
    check_9fd29a9da5cc_67 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_9fd29a9da5cc_67 9999999, check_9fd29a9da5cc_67 10000000, check_9fd29a9da5cc_67 20000000, check_9fd29a9da5cc_67 20000001) =
    (false, true, true, false) := by decide

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文
第六十九条　生产经营单位违反本条例第四十二条规定，未定期检验特种劳动防护用品的，责令限期改正，处二万元以下的罚款；逾期未改正的，处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_9fd29a9da5cc_69 := inBand 2000000 5000000
theorem rule_9fd29a9da5cc_69 (fen : Nat) :
    check_9fd29a9da5cc_69 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_9fd29a9da5cc_69 1999999, check_9fd29a9da5cc_69 2000000, check_9fd29a9da5cc_69 5000000, check_9fd29a9da5cc_69 5000001) =
    (false, true, true, false) := by decide

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文
第七十一条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_9fd29a9da5cc_71 := reached 20240901
theorem rule_9fd29a9da5cc_71 (d : Nat) (h : check_9fd29a9da5cc_71 d) (later : Nat) (le : d ≤ later) :
    check_9fd29a9da5cc_71 later := reached_later h le
example : ¬ check_9fd29a9da5cc_71 20240831 ∧ check_9fd29a9da5cc_71 20240901 := by
  unfold check_9fd29a9da5cc_71 reached
  decide

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文
第五十九条　违反本条例第二十八条第二款规定，宗教活动场所在建筑物、构筑物外部设置宗教标识物，有下列情形之一的，由宗教事务部门会同有关部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款，并责令撤换直接负责的主管人员；情节严重的，处一万元以上五万元以下罚款，依法吊销设立许可并撤销登记：
（一）不符合法律、法规规定；
（二）违反规划要求，与周边整体环境风格明显不相协调；
（三）存在安全隐患。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_ac423f2b220e_59 := inBand 200000 1000000
theorem rule_ac423f2b220e_59 (fen : Nat) :
    check_ac423f2b220e_59 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_ac423f2b220e_59 199999, check_ac423f2b220e_59 200000, check_ac423f2b220e_59 1000000, check_ac423f2b220e_59 1000001) =
    (false, true, true, false) := by decide

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文
第六十条　违反本条例第四十二条、第四十三条第一款和第四十五条第二款规定，有下列情形之一的，由宗教事务部门会同有关部门责令改正，有违法所得、非法财物的，予以没收，可以并处一千元以上五千元以下罚款；情节严重的，并处五千元以上二万元以下罚款；构成违反治安管理行为的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任：
（一）信教公民在本人住所进行宗教生活，影响他人生产、生活；
（二）在宗教活动场所、宗教院校、指定的临时宗教活动地点以外的公共场所传教；
（三）运送、销售、复制、散发、摆放和张贴非法制作或者非法入境的宗教类出版物、印刷品、音像制品等宣传品。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_ac423f2b220e_60 := inBand 100000 500000
theorem rule_ac423f2b220e_60 (fen : Nat) :
    check_ac423f2b220e_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ac423f2b220e_60 99999, check_ac423f2b220e_60 100000, check_ac423f2b220e_60 500000, check_ac423f2b220e_60 500001) =
    (false, true, true, false) := by decide

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文
第六十二条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_ac423f2b220e_62 := reached 20210301
theorem rule_ac423f2b220e_62 (d : Nat) (h : check_ac423f2b220e_62 d) (later : Nat) (le : d ≤ later) :
    check_ac423f2b220e_62 later := reached_later h le
example : ¬ check_ac423f2b220e_62 20210228 ∧ check_ac423f2b220e_62 20210301 := by
  unfold check_ac423f2b220e_62 reached
  decide

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文
第四十九条　本办法自2026年7月1日起施行。
施行日 · 「本办法自2026年7月1日起施行。」
-/
def check_79188b42c64e_49 := reached 20260701
theorem rule_79188b42c64e_49 (d : Nat) (h : check_79188b42c64e_49 d) (later : Nat) (le : d ≤ later) :
    check_79188b42c64e_49 later := reached_later h le
example : ¬ check_79188b42c64e_49 20260630 ∧ check_79188b42c64e_49 20260701 := by
  unfold check_79188b42c64e_49 reached
  decide

/- 《福建省实施《中华人民共和国农村土地承包法》若干问题的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7710537f5
原文
第九条　土地承包经营权采取互换、转让方式流转，当事人要求登记的，按照下列程序进行：
（一）申请人向县级人民政府主管农业的部门提交申请书、流转合同原件及其复印件、相应权属证书原件及其复印件；土地承包经营权属于通过家庭承包方式取得的，还应当提交发包方备案或者同意的证明；
（二）县级人民政府主管农业的部门应当自收到申请材料之日起七日内审查完毕。经审查符合条件的，县级人民政府应当在二十日内进行变更登记，但国家规定需要公示的，从其规定；不符合条件的，应当向申请人说明理由。
日数余量 · 「自收到申请材料之日起七日内」
-/
def check_7391ba17d580_9 := remaining .day 7
theorem rule_7391ba17d580_9 (used : Nat) :
    (∃ r : Int, check_7391ba17d580_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_7391ba17d580_9 .day 6, check_7391ba17d580_9 .day 7, check_7391ba17d580_9 .day 8, check_7391ba17d580_9 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文
第三十一条　旅馆以及其他提供住宿服务的经营者、服务提供者应当通过主管部门信息管理系统如实登记旅客信息。
互联网住宿经营者、服务提供者应当向公安机关登记房源信息，包括住宿房屋基本情况、房屋所有权人身份信息和通信方式。
房屋出租人应当如实登记租赁房屋的流动人口身份信息和通信方式，并在房屋出租后的七日内将登记信息报送当地公安派出所或者受理机构。
日数余量 · 「七日内」
-/
def check_9a3a72d2880f_31 := remaining .day 7
theorem rule_9a3a72d2880f_31 (used : Nat) :
    (∃ r : Int, check_9a3a72d2880f_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_9a3a72d2880f_31 .day 6, check_9a3a72d2880f_31 .day 7, check_9a3a72d2880f_31 .day 8, check_9a3a72d2880f_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文
第五十二条　重点目标的管理单位违反本办法第二十六条第一项至第六项规定的，由公安机关给予警告，并责令改正；拒不改正的，处五万元以上十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处五千元以上一万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_9a3a72d2880f_52 := inBand 5000000 10000000
theorem rule_9a3a72d2880f_52 (fen : Nat) :
    check_9a3a72d2880f_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9a3a72d2880f_52 4999999, check_9a3a72d2880f_52 5000000, check_9a3a72d2880f_52 10000000, check_9a3a72d2880f_52 10000001) =
    (false, true, true, false) := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文
第五十四条　互联网同城快送业务经营者、服务提供者违反本办法第三十条规定的，由主管部门责令改正；拒不改正的，处二十万元以上五十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处五千元以上一万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_9a3a72d2880f_54 := inBand 20000000 50000000
theorem rule_9a3a72d2880f_54 (fen : Nat) :
    check_9a3a72d2880f_54 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_9a3a72d2880f_54 19999999, check_9a3a72d2880f_54 20000000, check_9a3a72d2880f_54 50000000, check_9a3a72d2880f_54 50000001) =
    (false, true, true, false) := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文
第五十五条　共享汽车、网络预约出租车经营者、服务提供者违反本办法第三十二条第一款、第二款规定的，由主管部门责令改正；拒不改正的，处十万元以上五十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处五万元以上十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_9a3a72d2880f_55 := inBand 10000000 50000000
theorem rule_9a3a72d2880f_55 (fen : Nat) :
    check_9a3a72d2880f_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_9a3a72d2880f_55 9999999, check_9a3a72d2880f_55 10000000, check_9a3a72d2880f_55 50000000, check_9a3a72d2880f_55 50000001) =
    (false, true, true, false) := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文
第五十六条　二手机动车交易经营者、服务提供者违反本办法第三十三条规定，未对交易双方当事人身份进行查验或者对身份不明、拒绝身份查验的交易当事人提供服务的，由主管部门责令改正；拒不改正的，处十万元以上二十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处五万元以上十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_9a3a72d2880f_56 := inBand 10000000 20000000
theorem rule_9a3a72d2880f_56 (fen : Nat) :
    check_9a3a72d2880f_56 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_9a3a72d2880f_56 9999999, check_9a3a72d2880f_56 10000000, check_9a3a72d2880f_56 20000000, check_9a3a72d2880f_56 20000001) =
    (false, true, true, false) := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文
第五十七条　散装汽油、瓶装燃气销售等业务经营者、服务提供者，成品油销售站点、瓶装燃气灌装站违反本办法第三十五条规定的，由主管部门给予警告，并责令改正；拒不改正的，处一万元以上五万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9a3a72d2880f_57 := inBand 1000000 5000000
theorem rule_9a3a72d2880f_57 (fen : Nat) :
    check_9a3a72d2880f_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9a3a72d2880f_57 999999, check_9a3a72d2880f_57 1000000, check_9a3a72d2880f_57 5000000, check_9a3a72d2880f_57 5000001) =
    (false, true, true, false) := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文
第五十八条　互联网服务提供者违反本办法第三十七条规定的，由主管部门责令改正；拒不改正的，处五万元以上二十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_9a3a72d2880f_58 := inBand 5000000 20000000
theorem rule_9a3a72d2880f_58 (fen : Nat) :
    check_9a3a72d2880f_58 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_9a3a72d2880f_58 4999999, check_9a3a72d2880f_58 5000000, check_9a3a72d2880f_58 20000000, check_9a3a72d2880f_58 20000001) =
    (false, true, true, false) := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文
第五十九条　本办法自2022年9月1日起施行。
施行日 · 「本办法自2022年9月1日起施行。」
-/
def check_9a3a72d2880f_59 := reached 20220901
theorem rule_9a3a72d2880f_59 (d : Nat) (h : check_9a3a72d2880f_59 d) (later : Nat) (le : d ≤ later) :
    check_9a3a72d2880f_59 later := reached_later h le
example : ¬ check_9a3a72d2880f_59 20220831 ∧ check_9a3a72d2880f_59 20220901 := by
  unfold check_9a3a72d2880f_59 reached
  decide

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文
第十五条　人民政府、监察委员会、人民法院或者人民检察院应当在常务委员会举行会议的二十日前，由其办事机构将专项工作报告送交有关专门委员会或者常务委员会有关工作机构征求意见；有关专门委员会或者常务委员会有关工作机构应当在五日内将意见回复报告机关。
人民政府、监察委员会、人民法院或者人民检察院对专项工作报告进行修改后，在常务委员会举行会议的十日前送交常务委员会。
常务委员会办事机构应当在常务委员会举行会议的七日前，将专项工作报告发给常务委员会组成人员。
临时召集的常务委员会会议不适用前三款的时限规定。
日数余量 · 「五日内」
-/
def check_0b08bedcdc43_15 := remaining .day 5
theorem rule_0b08bedcdc43_15 (used : Nat) :
    (∃ r : Int, check_0b08bedcdc43_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_0b08bedcdc43_15 .day 4, check_0b08bedcdc43_15 .day 5, check_0b08bedcdc43_15 .day 6, check_0b08bedcdc43_15 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
