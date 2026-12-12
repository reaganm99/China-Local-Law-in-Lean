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

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文
第三十一条　违反本条例第十二条第二款规定的，由净月区管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，并处二万元以上十万元以下的罚款；逾期未恢复原状或者未采取有效措施的，由净月区管委会责令停止施工。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_af72032b615f_31 := inBand 2000000 10000000
theorem rule_af72032b615f_31 (fen : Nat) :
    check_af72032b615f_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_af72032b615f_31 1999999, check_af72032b615f_31 2000000, check_af72032b615f_31 10000000, check_af72032b615f_31 10000001) =
    (false, true, true, false) := by decide

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文
第三十二条　违反本条例第十三条第一款、第二十七条规定的，由净月区管委会责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_af72032b615f_32 := inBand 50000000 100000000
theorem rule_af72032b615f_32 (fen : Nat) :
    check_af72032b615f_32 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_af72032b615f_32 49999999, check_af72032b615f_32 50000000, check_af72032b615f_32 100000000, check_af72032b615f_32 100000001) =
    (false, true, true, false) := by decide

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文
第三十五条　违反本条例第二十五条第一款、第二款规定的，由净月区管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下的罚款；情节严重的，并处十万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_af72032b615f_35 := inBand 5000000 10000000
theorem rule_af72032b615f_35 (fen : Nat) :
    check_af72032b615f_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_af72032b615f_35 4999999, check_af72032b615f_35 5000000, check_af72032b615f_35 10000000, check_af72032b615f_35 10000001) =
    (false, true, true, false) := by decide

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文
第三十六条　违反本条例第二十八条第（一）、（二）项规定的，由净月区管委会责令恢复原状或者现场清理，并处五十元的罚款。违反第（三）、（四）、（五）、（六）、（七）、（八）、（九）、（十）、（十一）、（十二）、（十三）项规定的，由净月区管委会进行批评教育、劝阻、责令改正；不听劝阻，拒不改正的，予以警告或者处五百元以下的罚款；情节严重的，处一千元以下的罚款；造成损失的，依法承担赔偿责任。违反第（十四）项规定的，由净月区管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上一万元以下的罚款。违反第（十五）、（十六）项规定的，依照有关法律、法规的规定进行处罚。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_af72032b615f_36 := inBand 100000 1000000
theorem rule_af72032b615f_36 (fen : Nat) :
    check_af72032b615f_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_af72032b615f_36 99999, check_af72032b615f_36 100000, check_af72032b615f_36 1000000, check_af72032b615f_36 1000001) =
    (false, true, true, false) := by decide

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文
第九条　非职务发明的发明人或者设计人需要专利申请服务，但无能力支付专利服务费用的，可以以书面形式向市专利管理部门提出资助申请。
市专利管理部门应当在收到书面申请之日起15日内作出是否提供资助的书面审查决定，并将决定告知申请人。经审查符合规定的，市专利管理部门应当在作出决定的同时对申请人提供资助。
日数余量 · 「15日内」
-/
def check_d78400280e99_9 := remaining .day 15
theorem rule_d78400280e99_9 (used : Nat) :
    (∃ r : Int, check_d78400280e99_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d78400280e99_9 .day 14, check_d78400280e99_9 .day 15, check_d78400280e99_9 .day 16, check_d78400280e99_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文
第十四条　有下列情形之一的，专利权人或者相关人员应当向有关部门提供有效的专利权证明：
（一）申报市级科技、经济计划的项目中含有专利权的；
（二）请求专利管理部门或者海关保护专利权的；
（三）举办会展活动涉及专利权的；
（四）以专利权作价出资或者进行专利资产评估的；
（五）以专利权质押的；
（六）进口货物涉及专利权的；
（七）引进技术设备涉及专利权的；
（八）其他需要认定专利权有效的。
任一情形 · 「有下列情形之一的，专利权人或者相关人员应当向有关部门提供有效的专利权证明：」
-/
def check_d78400280e99_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_d78400280e99_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_d78400280e99_14 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_d78400280e99_14, and_assoc]
example : (check_d78400280e99_14 false false false false false false false false, check_d78400280e99_14 false false false false false false false true, check_d78400280e99_14 true false false false false false false false) =
    (false, true, true) := by decide

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文
第二十四条　在处理专利侵权纠纷过程中，被请求人提出无效宣告请求并被专利复审委员会受理的，可以请求市专利管理部门中止处理。但具有下列情形之一的，市专利管理部门可以不中止处理程序：
（一）专利权人出具的国务院专利行政部门作出的检索报告，未发现导致实用新型专利丧失新颖性、创造性的；
（二）被请求人宣告该项专利权无效所提供的证据或者依据不成立的；
（三）被请求人提供的证据足以证明其使用的技术已经公知的；
（四）根据国家有关规定，认为不应当中止的其他情况。
任一情形 · 「但具有下列情形之一的，市专利管理部门可以不中止处理程序：」
-/
def check_d78400280e99_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d78400280e99_24 (x1 x2 x3 x4 : Bool) :
    check_d78400280e99_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d78400280e99_24, and_assoc]
example : (check_d78400280e99_24 false false false false, check_d78400280e99_24 false false false true, check_d78400280e99_24 true false false false) =
    (false, true, true) := by decide

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文
第二十五条　市专利管理部门发现或者接受举报发现假冒他人专利和冒充专利行为的，应当在7日内立案，并在立案之日起6个月内依法作出处理决定。
日数余量 · 「7日内」
-/
def check_d78400280e99_25 := remaining .day 7
theorem rule_d78400280e99_25 (used : Nat) :
    (∃ r : Int, check_d78400280e99_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_d78400280e99_25 .day 6, check_d78400280e99_25 .day 7, check_d78400280e99_25 .day 8, check_d78400280e99_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文
第二十六条　市专利管理部门在处理专利纠纷、查处假冒他人专利行为和冒充专利行为调查收集证据时，可以行使下列职权：
（一）询问当事人和证人，调查、现场勘验有关情况；
（二）查阅、复制与案件有关的合同、发票、帐册等资料；
（三）对涉嫌侵权产品抽样取证；
（四）在证据可能灭失或者以后难以取得，又无法进行抽样的情况下，可以进行登记保存，并于7日内作出决定。
日数余量 · 「7日内」
-/
def check_d78400280e99_26 := remaining .day 7
theorem rule_d78400280e99_26 (used : Nat) :
    (∃ r : Int, check_d78400280e99_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_d78400280e99_26 .day 6, check_d78400280e99_26 .day 7, check_d78400280e99_26 .day 8, check_d78400280e99_26 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文
第二十九条　假冒他人专利的，除依法承担民事责任外，由市专利管理部门责令改正并予以公告，没收违法所得，可以并处违法所得1倍以上3倍以下的罚款；没有违法所得的，可以处10000元以上50000元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「10000元以上50000元以下的罚款」
-/
def check_d78400280e99_29 := inBand 1000000 5000000
theorem rule_d78400280e99_29 (fen : Nat) :
    check_d78400280e99_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d78400280e99_29 999999, check_d78400280e99_29 1000000, check_d78400280e99_29 5000000, check_d78400280e99_29 5000001) =
    (false, true, true, false) := by decide

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文
第六十一条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_d99aee4c0f45_61 := reached 20240501
theorem rule_d99aee4c0f45_61 (d : Nat) (h : check_d99aee4c0f45_61 d) (later : Nat) (le : d ≤ later) :
    check_d99aee4c0f45_61 later := reached_later h le
example : ¬ check_d99aee4c0f45_61 20240430 ∧ check_d99aee4c0f45_61 20240501 := by
  unfold check_d99aee4c0f45_61 reached
  decide

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文
第六十六条　本条例自2022年9月27日起施行。
施行日 · 「本条例自2022年9月27日起施行。」
-/
def check_fd0676113048_66 := reached 20220927
theorem rule_fd0676113048_66 (d : Nat) (h : check_fd0676113048_66 d) (later : Nat) (le : d ≤ later) :
    check_fd0676113048_66 later := reached_later h le
example : ¬ check_fd0676113048_66 20220926 ∧ check_fd0676113048_66 20220927 := by
  unfold check_fd0676113048_66 reached
  decide

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文
第二十条　违反本条例第十四条规定的，由价格主管部门责令其限期改正，没收违法所得，可以并处违法所得五倍以下的罚款；没有违法所得的，可以处二万元以上二十万元以下的罚款；情节严重的，责令停业整顿。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_b9d7096a1780_20 := inBand 2000000 20000000
theorem rule_b9d7096a1780_20 (fen : Nat) :
    check_b9d7096a1780_20 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_b9d7096a1780_20 1999999, check_b9d7096a1780_20 2000000, check_b9d7096a1780_20 20000000, check_b9d7096a1780_20 20000001) =
    (false, true, true, false) := by decide

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文
第十九条　在伊通河城区段管理范围内，禁止下列行为：
（一）采砂、取土、晒粮、埋坟、开荒种地、放养畜禽；
（二）弃置石渣、煤灰、泥土、垃圾、残雪；
（三）在滩地上挖筑鱼塘、设置拦河渔具、网鱼、炸鱼、电鱼、毒鱼；
（四）射杀、捕捉野生动物；
（五）清洗车辆或者其他物体；
（六）有损城市市容和环境卫生的行为。
禁止行为 · 「在伊通河城区段管理范围内，禁止下列行为：」
-/
def check_e9fe6c53d35b_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e9fe6c53d35b_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e9fe6c53d35b_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e9fe6c53d35b_19, and_assoc]
example : (check_e9fe6c53d35b_19 false false false false false false, check_e9fe6c53d35b_19 false false false false false true, check_e9fe6c53d35b_19 true false false false false false) =
    (false, true, true) := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文
第十三条　新设立的单位应当自设立之日起三十日内向市住房公积金管理中心申请办理住房公积金缴存登记，并自登记之日起二十日内，为本单位职工办理住房公积金账户设立手续。
日数余量 · 「自设立之日起三十日内」
-/
def check_d5befb561a8b_13 := remaining .day 30
theorem rule_d5befb561a8b_13 (used : Nat) :
    (∃ r : Int, check_d5befb561a8b_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d5befb561a8b_13 .day 29, check_d5befb561a8b_13 .day 30, check_d5befb561a8b_13 .day 31, check_d5befb561a8b_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文
第十四条　单位录用职工的，应当自录用之日起三十日内向市住房公积金管理中心申请办理缴存登记，并办理职工住房公积金账户的设立、启封手续，协助职工办理转移手续。
单位与职工终止劳动关系的，单位应当自劳动关系终止之日起三十日内为职工办理住房公积金账户转移或者封存手续。单位未在规定期限内办理的，职工可以向市住房公积金管理中心申请办理。
日数余量 · 「自录用之日起三十日内」
-/
def check_d5befb561a8b_14 := remaining .day 30
theorem rule_d5befb561a8b_14 (used : Nat) :
    (∃ r : Int, check_d5befb561a8b_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d5befb561a8b_14 .day 29, check_d5befb561a8b_14 .day 30, check_d5befb561a8b_14 .day 31, check_d5befb561a8b_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文
第十五条　单位合并、分立、撤销、解散或者破产的，应当自合并、分立、撤销、解散或者破产之日起三十日内，由原单位或者清算组织向市住房公积金管理中心申请办理变更登记或者注销登记，并自办妥变更登记或者注销登记之日起二十日内，为本单位职工办理住房公积金账户转移或者封存手续。单位未在规定期限内办理的，职工可以向市住房公积金管理中心申请办理。
日数余量 · 「自合并、分立、撤销、解散或者破产之日起三十日内」
-/
def check_d5befb561a8b_15 := remaining .day 30
theorem rule_d5befb561a8b_15 (used : Nat) :
    (∃ r : Int, check_d5befb561a8b_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d5befb561a8b_15 .day 29, check_d5befb561a8b_15 .day 30, check_d5befb561a8b_15 .day 31, check_d5befb561a8b_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文
第十八条　住房公积金月缴存额中，职工个人缴存部分为职工本人上一年度月平均工资乘以职工住房公积金缴存比例；单位缴存部分为职工本人上一年度月平均工资乘以单位住房公积金缴存比例。
新参加工作的职工从参加工作的第二个月开始缴存住房公积金，月缴存额为职工本人当月工资乘以职工住房公积金缴存比例。单位新调入的职工从调入单位发放工资之日起缴存住房公积金，月缴存额为职工本人当月工资乘以职工住房公积金缴存比例。
住房公积金职工个人缴存部分由所在单位每月从工资中代扣代缴。自每月发放职工工资之日起五日内，单位应当将其缴存的和为职工代缴的住房公积金汇缴到职工住房公积金个人专户。
日数余量 · 「自每月发放职工工资之日起五日内」
-/
def check_d5befb561a8b_18 := remaining .day 5
theorem rule_d5befb561a8b_18 (used : Nat) :
    (∃ r : Int, check_d5befb561a8b_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_d5befb561a8b_18 .day 4, check_d5befb561a8b_18 .day 5, check_d5befb561a8b_18 .day 6, check_d5befb561a8b_18 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文
第二十条　单位确有困难，具有下列情形之一的，可以申请降低住房公积金缴存比例或者缓缴住房公积金：
（一）处于停产或者半停产状态的；
（二）经依法批准缓缴养老和失业保险费的；
（三）缴存住房公积金确有困难的其他情形。
任一情形 · 「单位确有困难，具有下列情形之一的，可以申请降低住房公积金缴存比例或者缓缴住房公积金：」
-/
def check_d5befb561a8b_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d5befb561a8b_20 (x1 x2 x3 : Bool) :
    check_d5befb561a8b_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d5befb561a8b_20, and_assoc]
example : (check_d5befb561a8b_20 false false false, check_d5befb561a8b_20 false false true, check_d5befb561a8b_20 true false false) =
    (false, true, true) := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文
第二十一条　符合本条例第二十条规定申请降低缴存比例或者缓缴住房公积金的，应当经本单位职工代表大会或者工会讨论通过，并经市住房公积金管理中心审核，报市住房公积金管理委员会批准。单位应当自接到批准文件之日起十五日内到市住房公积金管理中心办理相关手续。
单位降低住房公积金缴存比例或者缓缴住房公积金超过一年需要继续降低缴存比例或者缓缴的，应当在期满之日前三十日内按前款规定重新办理相关手续。
经批准降低住房公积金缴存比例或者缓缴住房公积金的单位经济效益好转后，应当提高缴存比例或者补缴缓缴的住房公积金，有条件的可以补缴降低缴存比例期间少缴的住房公积金。
日数余量 · 「自接到批准文件之日起十五日内」
-/
def check_d5befb561a8b_21 := remaining .day 15
theorem rule_d5befb561a8b_21 (used : Nat) :
    (∃ r : Int, check_d5befb561a8b_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d5befb561a8b_21 .day 14, check_d5befb561a8b_21 .day 15, check_d5befb561a8b_21 .day 16, check_d5befb561a8b_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文
第二十五条　职工申请提取住房公积金账户内存储余额的，应当按照规定提供材料，并对材料的真实性负责。市住房公积金管理中心应当自受理之日起三日内作出决定，并通知申请人。
任何人不得通过欺骗手段提取本人、他人住房公积金。
日数余量 · 「自受理之日起三日内」
-/
def check_d5befb561a8b_25 := remaining .day 3
theorem rule_d5befb561a8b_25 (used : Nat) :
    (∃ r : Int, check_d5befb561a8b_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d5befb561a8b_25 .day 2, check_d5befb561a8b_25 .day 3, check_d5befb561a8b_25 .day 4, check_d5befb561a8b_25 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文
第二十六条　缴存住房公积金的职工，在购买、建造、翻建、大修自住住房时，可以向市住房公积金管理中心申请住房公积金贷款。
职工申请住房公积金贷款的，应当符合下列条件：
（一）申请贷款前职工缴存住房公积金达到市住房公积金管理委员会规定的年限，且公积金账户处于正常缴存状态；
（二）自有资金支付购房款不低于规定比例；
（三）具有稳定的经济收入和贷款偿还能力；
（四）信用良好，无明显不良信用记录；
（五）提供必要的担保；
（六）市住房公积金管理委员会规定的其他条件。
全部条件 · 「职工申请住房公积金贷款的，应当符合下列条件：」
-/
def check_d5befb561a8b_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_d5befb561a8b_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d5befb561a8b_26 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_d5befb561a8b_26, and_assoc]
example : (check_d5befb561a8b_26 true true true true true true, check_d5befb561a8b_26 true true true true true false, check_d5befb561a8b_26 false true true true true true) =
    (true, false, false) := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文
第二十八条　职工申请住房公积金贷款应当向市住房公积金管理中心提出申请。市住房公积金管理中心应当自受理住房公积金贷款申请之日起十日内作出准予贷款或者不予贷款的决定，并通知申请人。准予贷款的，由受委托办理住房公积金金融业务的商业银行办理贷款手续；不予贷款的，应当说明理由。
任何单位和个人不得通过伪造、变造材料等手段骗取住房公积金贷款。
日数余量 · 「自受理住房公积金贷款申请之日起十日内」
-/
def check_d5befb561a8b_28 := remaining .day 10
theorem rule_d5befb561a8b_28 (used : Nat) :
    (∃ r : Int, check_d5befb561a8b_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d5befb561a8b_28 .day 9, check_d5befb561a8b_28 .day 10, check_d5befb561a8b_28 .day 11, check_d5befb561a8b_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文
第三十九条　违反本条例规定，单位不办理住房公积金缴存登记或者不为职工办理住房公积金账户设立手续的，由市住房公积金管理中心责令限期办理；逾期不办理的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d5befb561a8b_39 := inBand 1000000 5000000
theorem rule_d5befb561a8b_39 (fen : Nat) :
    check_d5befb561a8b_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d5befb561a8b_39 999999, check_d5befb561a8b_39 1000000, check_d5befb561a8b_39 5000000, check_d5befb561a8b_39 5000001) =
    (false, true, true, false) := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文
第四十三条　违反本条例规定，单位阻挠、拒绝接受监督检查，或者谎报、瞒报相关信息的，由市住房公积金管理中心责令改正；拒不改正的，予以通报批评，可以对单位处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_d5befb561a8b_43 := inBand 200000 2000000
theorem rule_d5befb561a8b_43 (fen : Nat) :
    check_d5befb561a8b_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d5befb561a8b_43 199999, check_d5befb561a8b_43 200000, check_d5befb561a8b_43 2000000, check_d5befb561a8b_43 2000001) =
    (false, true, true, false) := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文
第四十五条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_d5befb561a8b_45 := reached 20250101
theorem rule_d5befb561a8b_45 (d : Nat) (h : check_d5befb561a8b_45 d) (later : Nat) (le : d ≤ later) :
    check_d5befb561a8b_45 later := reached_later h le
example : ¬ check_d5befb561a8b_45 20241231 ∧ check_d5befb561a8b_45 20250101 := by
  unfold check_d5befb561a8b_45 reached
  decide

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文
第五十五条　城市供水企业、二次供水设施产权单位或者其委托的管理服务单位有下列行为之一的，由城市供水主管部门责令限期改正，可处以五千元以上三万元以下罚款；情节严重的，报同级人民政府批准，可以责令停业整顿；对负有直接责任的主管人员和其他直接责任人员，其所在单位或者上级机关可以给予处分：
（一）供水水量、水压不符合国家规定标准或者不符合供用水合同约定的；
（二）擅自停止供水或者未履行停水通知义务的；
（三）未按照规定检修供水设施或者在供水设施发生故障后未及时抢修的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_7b8391d0e3f8_55 := inBand 500000 3000000
theorem rule_7b8391d0e3f8_55 (fen : Nat) :
    check_7b8391d0e3f8_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_7b8391d0e3f8_55 499999, check_7b8391d0e3f8_55 500000, check_7b8391d0e3f8_55 3000000, check_7b8391d0e3f8_55 3000001) =
    (false, true, true, false) := by decide

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文
第五十七条　违反本条例规定，有下列行为之一的，由城市供水主管部门责令停止违法行为，限期改正，并可以按照下列规定进行处罚：
（一）在规定的城市公共供水管道及其附属设施的安全保护范围内进行危害供水设施安全活动的，可处以三千元以上一万元以下罚款；
（二）将自建设施供水管网系统与城市公共供水管网系统直接连接的，可处以三千元以上三万元以下罚款；
（三）产生或者使用有毒有害物质的单位将其生产用水管网系统与城市公共供水管网系统直接连接的，可处以一万元以上三万元以下罚款；
（四）在城市公共供水管道上直接装泵抽水的，可处以五百元以上三千元以下罚款；
（五）故意损坏或者擅自拆除、改装、迁移城市公共供水设施的，可处以三千元以上三万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市供水主管部门责令停止违法行为，限期改正，并可以按照下列规定进行处罚：」
-/
def check_7b8391d0e3f8_57 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7b8391d0e3f8_57 (x1 x2 x3 x4 x5 : Bool) :
    check_7b8391d0e3f8_57 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7b8391d0e3f8_57, and_assoc]
example : (check_7b8391d0e3f8_57 false false false false false, check_7b8391d0e3f8_57 false false false false true, check_7b8391d0e3f8_57 true false false false false) =
    (false, true, true) := by decide

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文
第五十八条　违反本条例规定，转供或者盗用城市公共供水的，由城市供水主管部门责令限期改正，对居民用户可处以五百元以上二千元以下罚款，单位用户可处以五千元以上二万元以下罚款，还需向城市供水企业补交水费。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_7b8391d0e3f8_58 := inBand 50000 200000
theorem rule_7b8391d0e3f8_58 (fen : Nat) :
    check_7b8391d0e3f8_58 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7b8391d0e3f8_58 49999, check_7b8391d0e3f8_58 50000, check_7b8391d0e3f8_58 200000, check_7b8391d0e3f8_58 200001) =
    (false, true, true, false) := by decide

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文
第五十九条　违反本条例规定，有下列行为之一的，由卫生监督机构责令限期改正，并处以一万元以上三万元以下罚款：
（一）城市供水企业、二次供水设施的产权单位或者其委托的管理服务单位未按规定进行水质检测的；
（二）二次供水设施的产权单位或者其委托的管理服务单位，未按规定对各类储水设施进行清洗消毒的。
任一情形 · 「违反本条例规定，有下列行为之一的，由卫生监督机构责令限期改正，并处以一万元以上三万元以下罚款：」
-/
def check_7b8391d0e3f8_59 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7b8391d0e3f8_59 (x1 x2 : Bool) :
    check_7b8391d0e3f8_59 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7b8391d0e3f8_59]
example : (check_7b8391d0e3f8_59 false false, check_7b8391d0e3f8_59 false true, check_7b8391d0e3f8_59 true false) =
    (false, true, true) := by decide

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文
第四十四条　违反本条例规定，促进中小企业发展工作的综合管理部门及其他有关部门的工作人员，有下列行为之一的，对负有责任的领导人员和直接责任人员，由任免机关或者监察机关按照管理权限给予处理：
（一）对中小企业设置不平等标准或者条件的；
（二）未按照规定受理、办理中小企业诉求或者反馈办理结果的；
（三）不履行法定职责或者义务的；
（四）实施本条例禁止行为的；
（五）其他违反本条例规定的行为。
任一情形 · 「违反本条例规定，促进中小企业发展工作的综合管理部门及其他有关部门的工作人员，有下列行为之一的，对负有责任的领导人员和直接责任人员，由任免机关或者监察机关按照管理权限给予处理：」
-/
def check_4fb0b796d6ac_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4fb0b796d6ac_44 (x1 x2 x3 x4 x5 : Bool) :
    check_4fb0b796d6ac_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4fb0b796d6ac_44, and_assoc]
example : (check_4fb0b796d6ac_44 false false false false false, check_4fb0b796d6ac_44 false false false false true, check_4fb0b796d6ac_44 true false false false false) =
    (false, true, true) := by decide

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文
第四十五条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_4fb0b796d6ac_45 := reached 20250501
theorem rule_4fb0b796d6ac_45 (d : Nat) (h : check_4fb0b796d6ac_45 d) (later : Nat) (le : d ≤ later) :
    check_4fb0b796d6ac_45 later := reached_later h le
example : ¬ check_4fb0b796d6ac_45 20250430 ∧ check_4fb0b796d6ac_45 20250501 := by
  unfold check_4fb0b796d6ac_45 reached
  decide

/- 《长春市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666afb4227d8a
原文
第三十八条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_9f34d4ba9c4c_38 := reached 20250501
theorem rule_9f34d4ba9c4c_38 (d : Nat) (h : check_9f34d4ba9c4c_38 d) (later : Nat) (le : d ≤ later) :
    check_9f34d4ba9c4c_38 later := reached_later h le
example : ¬ check_9f34d4ba9c4c_38 20250430 ∧ check_9f34d4ba9c4c_38 20250501 := by
  unfold check_9f34d4ba9c4c_38 reached
  decide

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文
第三十条　公园内禁止下列行为：
（一）排放污水、粉尘、有毒有害气体，倾倒垃圾等污染环境的行为；
（二）取土、采石、挖砂，采挖植物及果实、攀折花木、损毁草坪，捕捉、恐吓、伤害动物或者在非投喂区投喂动物等损坏财物的行为；
（三）在建筑物、构筑物、树木、雕塑作品上涂写、刻画、吊挂、晾晒，设置户外商业性广告设施，擅自张贴或者悬挂各类宣传品等破坏景观的行为；
（四）燃放烟花爆竹、营火、烧烤、焚烧枯枝落叶等可能引起火灾的行为；
（五）游商兜售、商品展销、擅自发放传单、卖艺、募捐以及商业性表演等扰乱管理秩序的行为；
（六）翻越围墙、栏杆、绿篱，随地吐痰、便溺，乱扔垃圾、杂物等不文明行为；
（七）在非指定区域游泳、垂钓、滑冰（雪）、宿营等危及人身安全的行为；
（八）其他妨碍公园管理的行为。
禁止行为 · 「公园内禁止下列行为：」
-/
def check_5dd8178d2b35_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_5dd8178d2b35_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_5dd8178d2b35_30 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_5dd8178d2b35_30, and_assoc]
example : (check_5dd8178d2b35_30 false false false false false false false false, check_5dd8178d2b35_30 false false false false false false false true, check_5dd8178d2b35_30 true false false false false false false false) =
    (false, true, true) := by decide

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文
第十三条　养犬重点管理区内养犬人应当具备下列条件：
（一）有完全民事行为能力；
（二）有固定住所且独户居住；
（三）无遗弃、虐待犬只行为记录；
（四）完成公安机关免费提供的养犬管理法规学习和养犬常识培训。
全部条件 · 「养犬重点管理区内养犬人应当具备下列条件：」
-/
def check_f608e370159b_13 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_f608e370159b_13 (x1 x2 x3 x4 : Bool) :
    check_f608e370159b_13 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_f608e370159b_13, and_assoc]
example : (check_f608e370159b_13 true true true true, check_f608e370159b_13 true true true false, check_f608e370159b_13 false true true true) =
    (true, false, false) := by decide

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文
第十五条　公安机关收到申请人提交的相关材料后，经审查符合养犬登记条件的，应当在五个工作日内作出准予登记的决定，发放养犬证、电子犬牌。不符合养犬登记条件的，应当说明理由，并告知申请人在七日内自行处理犬只或者送交犬留置所。
电子犬牌的成本费用由养犬人承担。
工作日数余量 · 「五个工作日内」
-/
def check_f608e370159b_15 := remaining .workday 5
theorem rule_f608e370159b_15 (used : Nat) :
    (∃ r : Int, check_f608e370159b_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f608e370159b_15 .workday 4, check_f608e370159b_15 .workday 5, check_f608e370159b_15 .workday 6, check_f608e370159b_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文
第十七条　养犬人将犬只转让、赠与的，受让人应当自受让之日起十五日内，持原养犬证到养犬登记办理点办理变更手续。
养犬人居住地变更的，应当自变更之日起七日内，到养犬登记办理点办理变更手续。
犬只死亡、失踪或者转让的，养犬人应当自犬只死亡、失踪或者转让之日起十五日内到养犬登记办理点办理注销手续。
养犬人放弃饲养犬只的，应当将犬只送交犬留置所，并在十五日内到养犬登记办理点办理注销手续。
日数余量 · 「自受让之日起十五日内」
-/
def check_f608e370159b_17 := remaining .day 15
theorem rule_f608e370159b_17 (used : Nat) :
    (∃ r : Int, check_f608e370159b_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f608e370159b_17 .day 14, check_f608e370159b_17 .day 15, check_f608e370159b_17 .day 16, check_f608e370159b_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文
第二十一条　养犬人不得有下列行为：
（一）放任犬吠影响他人正常生活；
（二）放任犬只在城市道路上影响交通秩序和安全；
（三）放任、驱使犬只恐吓、伤害他人；
（四）在楼道等公共区域饲养犬只；
（五）遗弃、虐待犬只；
（六）违反法律、法规规定的其他行为。
禁止行为 · 「养犬人不得有下列行为：」
-/
def check_f608e370159b_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f608e370159b_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f608e370159b_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f608e370159b_21, and_assoc]
example : (check_f608e370159b_21 false false false false false false, check_f608e370159b_21 false false false false false true, check_f608e370159b_21 true false false false false false) =
    (false, true, true) := by decide

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文
第三十四条　经依法登记的犬只走失被收容的，犬留置所应当及时通知养犬人认领，养犬人应当在收到通知之日起五日内到犬留置所认领，犬只收容期间的费用由养犬人承担。
逾期不认领的走失犬只、无主犬只、因养犬人违反本条例被没收的犬只，以及养犬人送交的犬只，经检疫合格的，可以由符合条件的个人领养。
收容的犬只自被收容之日起三十日内无人认领或者领养的，由犬留置所按照有关规定处理。
日数余量 · 「五日内」
-/
def check_f608e370159b_34 := remaining .day 5
theorem rule_f608e370159b_34 (used : Nat) :
    (∃ r : Int, check_f608e370159b_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_f608e370159b_34 .day 4, check_f608e370159b_34 .day 5, check_f608e370159b_34 .day 6, check_f608e370159b_34 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文
第三十八条　有下列行为之一的，由公安机关予以处罚：
（一）违反本条例第十条第一款规定，在养犬重点管理区内饲养禁养犬名录中的犬种或者单位饲养犬只的，责令限期处理；逾期未处理的，没收犬只，并处二千元罚款。
（二）违反本条例第十二条规定，养犬人未按照规定办理养犬登记或者延续登记擅自养犬的，暂扣犬只，责令限期办理养犬登记手续；逾期未办理的，没收犬只，并处一千元罚款。
（三）违反本条例第十六条规定，携带外地犬只进入养犬重点管理区未按照规定备案的，责令限期备案；逾期未备案的，没收犬只，并处五百元以上一千元以下罚款。
（四）违反本条例第十七条第一款、第二款规定，养犬人未按照规定办理变更手续的，责令限期办理相关手续；逾期未办理的，没收犬只，撤销养犬证，并处五百元以上一千元以下罚款。
（五）养犬人有违反本条例第二十条第一项、第二项、第四项和第五项规定行为之一的，予以警告，可以并处五十元以上二百元以下罚款，情节严重的，没收犬只，撤销养犬证。
（六）违反本条例第二十条第六项、第二十一条第一项和第三项规定，未采取有效措施及时制止犬只持续吠叫、追咬，放任犬吠影响他人正常生活，放任、驱使犬只恐吓、伤害他人，构成违反治安管理行为的，按照《中华人民共和国治安管理处罚法》有关规定予以处罚。
（七）违反本条例第二十一条第二项和第四项规定，养犬人放任犬只在城市道路上影响交通秩序和安全或者在楼道等公共区域饲养犬只的，予以警告，可以并处二百元罚款，情节严重的，没收犬只，撤销养犬证。
（八）违反本条例第二十一条第五项，养犬人遗弃、虐待犬只的，撤销养犬证，并处二千元以上五千元以下罚款；遗弃犬只的养犬人五年内禁止养犬，虐待犬只的养犬人终身禁止养犬。
（九）违反本条例第二十二条规定，携带犬只进入禁止进入场所的，予以警告，可以并处二百元以上五百元以下罚款，情节严重的，没收犬只，撤销养犬证。
（十）违反本条例第三十七条第二款规定，未暂存犬只的养犬证并将复印件存入档案的，予以警告，处五百元以上一千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_f608e370159b_38 := inBand 5000 20000
theorem rule_f608e370159b_38 (fen : Nat) :
    check_f608e370159b_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_f608e370159b_38 4999, check_f608e370159b_38 5000, check_f608e370159b_38 20000, check_f608e370159b_38 20001) =
    (false, true, true, false) := by decide

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文
第三十九条　违反本条例第十一条第一款规定，养犬人未按规定对犬只进行狂犬病免疫的，由畜牧业管理部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由畜牧业管理部门委托动物诊疗机构代作处理，所需处理费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_f608e370159b_39 := inBand 100000 500000
theorem rule_f608e370159b_39 (fen : Nat) :
    check_f608e370159b_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f608e370159b_39 99999, check_f608e370159b_39 100000, check_f608e370159b_39 500000, check_f608e370159b_39 500001) =
    (false, true, true, false) := by decide

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文
第四十四条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_f608e370159b_44 := reached 20210801
theorem rule_f608e370159b_44 (d : Nat) (h : check_f608e370159b_44 d) (later : Nat) (le : d ≤ later) :
    check_f608e370159b_44 later := reached_later h le
example : ¬ check_f608e370159b_44 20210731 ∧ check_f608e370159b_44 20210801 := by
  unfold check_f608e370159b_44 reached
  decide

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文
第六十条　养老服务从业人员不得有下列行为：
（一）歧视、侮辱、虐待、遗弃老年人；
（二）偷盗、骗取、强行索要或者故意损毁老年人的财物；
（三）泄露老年人的隐私；
（四）诱导、欺骗老年人消费和投资；
（五）其他违反法律、法规、公序良俗和职业道德的行为。
禁止行为 · 「养老服务从业人员不得有下列行为：」
-/
def check_1f7058b70cb9_60 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1f7058b70cb9_60 (x1 x2 x3 x4 x5 : Bool) :
    check_1f7058b70cb9_60 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1f7058b70cb9_60, and_assoc]
example : (check_1f7058b70cb9_60 false false false false false, check_1f7058b70cb9_60 false false false false true, check_1f7058b70cb9_60 true false false false false) =
    (false, true, true) := by decide

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文
第八十五条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_1f7058b70cb9_85 := reached 20240501
theorem rule_1f7058b70cb9_85 (d : Nat) (h : check_1f7058b70cb9_85 d) (later : Nat) (le : d ≤ later) :
    check_1f7058b70cb9_85 later := reached_later h le
example : ¬ check_1f7058b70cb9_85 20240430 ∧ check_1f7058b70cb9_85 20240501 := by
  unfold check_1f7058b70cb9_85 reached
  decide

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文
第十条　销售农业机械的单位和个人，应当具备下列条件：
（一）有熟悉农业机械知识的人员；
（二）有必要的检测设备；
（三）有合格的经营场地及仓储设施。
全部条件 · 「销售农业机械的单位和个人，应当具备下列条件：」
-/
def check_9a302beea501_10 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_9a302beea501_10 (x1 x2 x3 : Bool) :
    check_9a302beea501_10 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_9a302beea501_10, and_assoc]
example : (check_9a302beea501_10 true true true, check_9a302beea501_10 true true false, check_9a302beea501_10 false true true) =
    (true, false, false) := by decide

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文
第十七条　维修农业机械的单位和个人，应当具备下列条件：
（一）有相应的维修技术人员；
（二）有必要的维修设施、设备和检测仪器；
（三）有必要的维修场所；
（四）有安全防护和环境保护措施。
全部条件 · 「维修农业机械的单位和个人，应当具备下列条件：」
-/
def check_9a302beea501_17 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_9a302beea501_17 (x1 x2 x3 x4 : Bool) :
    check_9a302beea501_17 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_9a302beea501_17, and_assoc]
example : (check_9a302beea501_17 true true true true, check_9a302beea501_17 true true true false, check_9a302beea501_17 false true true true) =
    (true, false, false) := by decide

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文
第三十四条　购买实行牌证管理的农业机械的单位和个人，应当在购置农业机械后三十日内持身份证明、农业机械来历证明、产品合格证等有关法定证明、凭证，到住所地农业机械管理部门申请领取农业机械登记证书、号牌和行驶（使用）证。尚未注册登记的农业机械，需要临时上道路行驶的，应当取得临时通行牌证。
农业机械管理部门应当在二个工作日内完成农业机械登记审查和安全技术检验，对符合前款规定条件并检验合格的，核发农业机械登记证书、号牌、行驶（使用）证和检验合格标志；对不符合前款规定条件的，应当向申请人书面说明不予登记的理由。
日数余量 · 「三十日内」
-/
def check_9a302beea501_34 := remaining .day 30
theorem rule_9a302beea501_34 (used : Nat) :
    (∃ r : Int, check_9a302beea501_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9a302beea501_34 .day 29, check_9a302beea501_34 .day 30, check_9a302beea501_34 .day 31, check_9a302beea501_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文
第四十二条　违反本条例第二十二条第一款规定的，由农业机械管理部门责令其农业机械所有者限期补提折旧费。违反第二款规定的，由农业机械管理部门负责收回国家投资或者补贴款，上缴财政，并处以五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_9a302beea501_42 := inBand 50000 500000
theorem rule_9a302beea501_42 (fen : Nat) :
    check_9a302beea501_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_9a302beea501_42 49999, check_9a302beea501_42 50000, check_9a302beea501_42 500000, check_9a302beea501_42 500001) =
    (false, true, true, false) := by decide

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文
第四十四条　违反本条例第三十七条规定的，由农业机械管理部门，责令限期补办相关手续；逾期不补办的，责令停止使用；拒不停止使用的，扣押拖拉机、联合收割机，并处二百元以上二千元以下罚款。
当事人补办相关手续的，应当及时退还扣押的拖拉机、联合收割机。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_9a302beea501_44 := inBand 20000 200000
theorem rule_9a302beea501_44 (fen : Nat) :
    check_9a302beea501_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_9a302beea501_44 19999, check_9a302beea501_44 20000, check_9a302beea501_44 200000, check_9a302beea501_44 200001) =
    (false, true, true, false) := by decide

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文
第四十五条　违反本条例第三十九条规定的，由农业机械管理部门责令限期达到技术状态标准或者责令停止使用，并处以一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_9a302beea501_45 := inBand 10000 50000
theorem rule_9a302beea501_45 (fen : Nat) :
    check_9a302beea501_45 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_9a302beea501_45 9999, check_9a302beea501_45 10000, check_9a302beea501_45 50000, check_9a302beea501_45 50001) =
    (false, true, true, false) := by decide

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文
第四十七条　实行牌证管理的农业机械驾驶人员有下列行为之一的，由农业机械安全监理机构处以二百元罚款，并处吊扣六个月驾驶证：
（一）饮酒后驾驶实行牌证管理的农业机械的；
（二）驾驶报废、拼装或者与本人证件准驾机型不符的实行牌证管理的农业机械的。
任一情形 · 「实行牌证管理的农业机械驾驶人员有下列行为之一的，由农业机械安全监理机构处以二百元罚款，并处吊扣六个月驾驶证：」
-/
def check_9a302beea501_47 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_9a302beea501_47 (x1 x2 : Bool) :
    check_9a302beea501_47 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_9a302beea501_47]
example : (check_9a302beea501_47 false false, check_9a302beea501_47 false true, check_9a302beea501_47 true false) =
    (false, true, true) := by decide

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文
第四十八条　实行牌证管理的农业机械驾驶人员有下列行为之一的，由农业机械安全监理机构按照以下标准处罚：
（一）无证驾驶实行牌证管理的农业机械或者违反规定载人的，处以二百元罚款；
（二）醉酒驾驶实行牌证管理的农业机械的，吊销驾驶证，并处以五百元罚款；
（三）驾驶实行牌证管理的农业机械造成安全事故后逃逸，尚未构成犯罪的，吊销驾驶证，并处以一千元罚款。
任一情形 · 「实行牌证管理的农业机械驾驶人员有下列行为之一的，由农业机械安全监理机构按照以下标准处罚：」
-/
def check_9a302beea501_48 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9a302beea501_48 (x1 x2 x3 : Bool) :
    check_9a302beea501_48 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9a302beea501_48, and_assoc]
example : (check_9a302beea501_48 false false false, check_9a302beea501_48 false false true, check_9a302beea501_48 true false false) =
    (false, true, true) := by decide

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文
第五十三条　当事人对行政处罚不服的，可以在接到处罚决定书之日起六十日内向作出处罚决定机关的上一级机关申请复议；对复议决定不服的，可以在接到复议决定之日起十五日内向人民法院起诉。当事人也可以在接到处罚决定书之日起三个月内直接向人民法院起诉。
当事人逾期不申请复议也不向人民法院起诉、又不履行处罚决定的，作出行政处罚决定的行政机关可以申请人民法院强制执行。
日数余量 · 「六十日内」
-/
def check_9a302beea501_53 := remaining .day 60
theorem rule_9a302beea501_53 (used : Nat) :
    (∃ r : Int, check_9a302beea501_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_9a302beea501_53 .day 59, check_9a302beea501_53 .day 60, check_9a302beea501_53 .day 61, check_9a302beea501_53 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文
第三十一条　违反本条例规定，有下列行为之一的，由县（市）区人民政府水行政主管部门按照以下规定予以处罚：
（一）不听劝阻，阻挠或者干扰供水设施建设以及维修的，处一千元以上五千元以下罚款；
（二）盗用或者擅自转供农村供水的，责令补交水费，拆除转供水设施，并处盗水或者擅自转供用水违法所得二倍以上五倍以下罚款；
（三）擅自改变用水性质的，责令改正，补交水费，处一千元以上三千元以下罚款；
（四）擅自改装、迁移、拆除或者破坏农村集中供水设施的，依照《中华人民共和国治安管理处罚法》进行处罚。
任一情形 · 「违反本条例规定，有下列行为之一的，由县（市）区人民政府水行政主管部门按照以下规定予以处罚：」
-/
def check_6c3174938729_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6c3174938729_31 (x1 x2 x3 x4 : Bool) :
    check_6c3174938729_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6c3174938729_31, and_assoc]
example : (check_6c3174938729_31 false false false false, check_6c3174938729_31 false false false true, check_6c3174938729_31 true false false false) =
    (false, true, true) := by decide

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文
第三十四条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_6c3174938729_34 := reached 20250501
theorem rule_6c3174938729_34 (d : Nat) (h : check_6c3174938729_34 d) (later : Nat) (le : d ≤ later) :
    check_6c3174938729_34 later := reached_later h le
example : ¬ check_6c3174938729_34 20250430 ∧ check_6c3174938729_34 20250501 := by
  unfold check_6c3174938729_34 reached
  decide

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文
第四十七条　违反本条例规定，随意堆放畜禽粪便的，由乡（镇）人民政府责令改正或者清除；拒不改正或者清除的，依法代为清除，其费用由违法行为人承担；情节严重或者造成严重后果的，对单位并处五百元以上三千元以下罚款，对个人并处一百元以上二百元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_b66879de6dcf_47 := inBand 50000 300000
theorem rule_b66879de6dcf_47 (fen : Nat) :
    check_b66879de6dcf_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_b66879de6dcf_47 49999, check_b66879de6dcf_47 50000, check_b66879de6dcf_47 300000, check_b66879de6dcf_47 300001) =
    (false, true, true, false) := by decide

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文
第四十八条　违反本条例规定，有下列情形之一的,由城市管理、城乡建设、生态环境部门或者其他依法行使监督管理权的部门责令改正,处以罚款，没收违法所得：
（一）在非指定地点堆放、弃置、抛撒、焚烧、倾倒生活垃圾或者将城镇生活垃圾向指定场所以外的农村转移、倾倒、填埋的；
（二）在非指定地点堆放、弃置、倾倒建筑垃圾或者将建筑垃圾向指定场所以外的农村转移、倾倒、填埋的；
（三）擅自关闭、闲置或者拆除农村生活垃圾处理设施、场所的。
单位有前款第一项行为的，处五万元以上五十万元以下的罚款；单位有前款第二项、第三项行为的，处十万元以上一百万元以下的罚款；个人有前款第一项行为的，处一百元以上五百元以下的罚款。
违反本条例规定，将工业废弃物、医疗废弃物向指定场所以外的农村转移、倾倒、填埋的，由生态环境主管部门按照国家和省、市有关法律法规予以处罚。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_b66879de6dcf_48 := inBand 5000000 50000000
theorem rule_b66879de6dcf_48 (fen : Nat) :
    check_b66879de6dcf_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_b66879de6dcf_48 4999999, check_b66879de6dcf_48 5000000, check_b66879de6dcf_48 50000000, check_b66879de6dcf_48 50000001) =
    (false, true, true, false) := by decide

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文
第四十九条　违反本条例规定，擅自拆除、迁移、改建、停用农村生活垃圾收集、转运设施、场所或者改变其用途的，由乡（镇）人民政府责令恢复原状，对单位可以并处一千元以上一万元以下罚款，对个人可以并处二百元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_b66879de6dcf_49 := inBand 100000 1000000
theorem rule_b66879de6dcf_49 (fen : Nat) :
    check_b66879de6dcf_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_b66879de6dcf_49 99999, check_b66879de6dcf_49 100000, check_b66879de6dcf_49 1000000, check_b66879de6dcf_49 1000001) =
    (false, true, true, false) := by decide

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文
第五十条　违反本条例规定，损毁污水管网或者处理设施，向其倾倒垃圾、渣土、施工泥浆等废弃物的，由县（市）区排水主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_b66879de6dcf_50 := inBand 10000000 30000000
theorem rule_b66879de6dcf_50 (fen : Nat) :
    check_b66879de6dcf_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_b66879de6dcf_50 9999999, check_b66879de6dcf_50 10000000, check_b66879de6dcf_50 30000000, check_b66879de6dcf_50 30000001) =
    (false, true, true, false) := by decide

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文
第二十一条　代表大会通过的法规，常务委员会应当在代表大会闭会后的10日内，向省人大常委会报请批准。
日数余量 · 「10日内」
-/
def check_3808b0159140_21 := remaining .day 10
theorem rule_3808b0159140_21 (used : Nat) :
    (∃ r : Int, check_3808b0159140_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_3808b0159140_21 .day 9, check_3808b0159140_21 .day 10, check_3808b0159140_21 .day 11, check_3808b0159140_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文
第七条　设立动物诊疗机构，应当具备下列条件：
（一）动物诊所具有一名以上备案的执业兽医师，动物医院具有三名以上备案的执业兽医师；
（二）有固定的动物诊疗场所，动物诊所使用面积不小于六十平方米，动物医院使用面积不小于一百二十平方米；
（三）动物诊疗场所选址距离畜禽养殖场、屠宰加工场、动物交易场所不少于二百米；
（四）设有独立的出入口，出入口不得设在居民住宅楼内或者院内，不得与同一建筑物的其他用户共用通道；
（五）具有布局合理的诊疗室、手术室、药房等设施；
（六）具有诊断、手术、消毒、冷藏、常规化验、污水处理等器械设备；
（七）从事动物颅腔、胸腔和腹腔手术的，具有手术台、X光机或者B超等器械设备和三名以上备案的执业兽医师。
全部条件 · 「设立动物诊疗机构，应当具备下列条件：」
-/
def check_05eda03d566b_7 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_05eda03d566b_7 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_05eda03d566b_7 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_05eda03d566b_7, and_assoc]
example : (check_05eda03d566b_7 true true true true true true true, check_05eda03d566b_7 true true true true true true false, check_05eda03d566b_7 false true true true true true true) =
    (true, false, false) := by decide

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文
第九条　畜牧兽医主管部门受理申请后，应当在十个工作日内完成对申请材料的审核和对动物诊疗场所的实地考查。符合规定条件的，畜牧兽医主管部门应当向申请人颁发动物诊疗许可证；不符合条件的，应当通知申请人，并书面说明理由。
工作日数余量 · 「十个工作日内」
-/
def check_05eda03d566b_9 := remaining .workday 10
theorem rule_05eda03d566b_9 (used : Nat) :
    (∃ r : Int, check_05eda03d566b_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_05eda03d566b_9 .workday 9, check_05eda03d566b_9 .workday 10, check_05eda03d566b_9 .workday 11, check_05eda03d566b_9 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文
第二十八条　违反本条例规定，未取得动物诊疗许可证从事动物诊疗活动的，由动物卫生监督机构责令停止诊疗活动，没收违法所得；违法所得在三万元以上的，并处违法所得一倍以上三倍以下罚款；没有违法所得或者违法所得不足三万元的，并处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_05eda03d566b_28 := inBand 300000 3000000
theorem rule_05eda03d566b_28 (fen : Nat) :
    check_05eda03d566b_28 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_05eda03d566b_28 299999, check_05eda03d566b_28 300000, check_05eda03d566b_28 3000000, check_05eda03d566b_28 3000001) =
    (false, true, true, false) := by decide

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文
第二十九条　违反本条例规定，动物诊疗机构有下列情形之一的，由动物卫生监督机构责令停止诊疗活动，没收违法所得；违法所得在三万元以上的，并处违法所得一倍以上三倍以下罚款；没有违法所得或者违法所得不足三万元的，并处三千元以上三万元以下罚款；情节严重的，并报原发证机关收回、注销其动物诊疗许可证。
（一）超出动物诊疗许可证核定的诊疗活动范围从事动物诊疗活动的；
（二）变更从业地点、诊疗活动范围未重新办理动物诊疗许可证的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_05eda03d566b_29 := inBand 300000 3000000
theorem rule_05eda03d566b_29 (fen : Nat) :
    check_05eda03d566b_29 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_05eda03d566b_29 299999, check_05eda03d566b_29 300000, check_05eda03d566b_29 3000000, check_05eda03d566b_29 3000001) =
    (false, true, true, false) := by decide

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文
第三十三条　违反本条例规定，动物诊疗机构未按照规定采取隔离、消毒等控制措施，造成动物疫病扩散的，由动物卫生监督机构责令改正，处一万元以上五万元以下罚款；情节严重的，由发证机关吊销动物诊疗许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_05eda03d566b_33 := inBand 1000000 5000000
theorem rule_05eda03d566b_33 (fen : Nat) :
    check_05eda03d566b_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_05eda03d566b_33 999999, check_05eda03d566b_33 1000000, check_05eda03d566b_33 5000000, check_05eda03d566b_33 5000001) =
    (false, true, true, false) := by decide

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文
第三十四条　违反本条例规定，未经兽医执业备案从事动物诊疗活动的，责令停止动物诊疗活动，没收违法所得，并处三千元以上三万元以下罚款;对其所在动物诊疗机构处一万元以上五万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_05eda03d566b_34 := inBand 300000 3000000
theorem rule_05eda03d566b_34 (fen : Nat) :
    check_05eda03d566b_34 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_05eda03d566b_34 299999, check_05eda03d566b_34 300000, check_05eda03d566b_34 3000000, check_05eda03d566b_34 3000001) =
    (false, true, true, false) := by decide

/- 《长春市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a339ea5078
原文
第十五条　转移危险废物的，应当严格按照国家相关规定，遵循就近原则，执行转移联单等制度。
危险废物在市内转移的，危险废物的移出人应当按照转移联单填写的内容转移危险废物；接受人应当对运抵的危险废物进行核实验收，并在接受之日起五个工作日内通过信息系统确认接受。
运抵的危险废物的名称、数量、特性、形态、包装方式与危险废物转移联单填写内容不符的，接受人应当及时告知移出人，视情况决定是否接受，同时向接受地生态环境主管部门报告。
工作日数余量 · 「五个工作日内」
-/
def check_2f418fe841d4_15 := remaining .workday 5
theorem rule_2f418fe841d4_15 (used : Nat) :
    (∃ r : Int, check_2f418fe841d4_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2f418fe841d4_15 .workday 4, check_2f418fe841d4_15 .workday 5, check_2f418fe841d4_15 .workday 6, check_2f418fe841d4_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a339ea5078
原文
第二十四条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_2f418fe841d4_24 := reached 20260501
theorem rule_2f418fe841d4_24 (d : Nat) (h : check_2f418fe841d4_24 d) (later : Nat) (le : d ≤ later) :
    check_2f418fe841d4_24 later := reached_later h le
example : ¬ check_2f418fe841d4_24 20260430 ∧ check_2f418fe841d4_24 20260501 := by
  unfold check_2f418fe841d4_24 reached
  decide

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文
第二十五条　违反本条例规定，广播电台、电视台、网络音视频服务提供者制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品的节目或者音视频信息的，由广播电视、网信等部门按照各自职责责令改正，给予警告；拒不改正或者情节严重的，处一万元以上十万元以下罚款，并可以责令暂停相关业务、停业整顿，对直接负责的主管人员和其他直接责任人员依法追究法律责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_30883d445a01_25 := inBand 1000000 10000000
theorem rule_30883d445a01_25 (fen : Nat) :
    check_30883d445a01_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_30883d445a01_25 999999, check_30883d445a01_25 1000000, check_30883d445a01_25 10000000, check_30883d445a01_25 10000001) =
    (false, true, true, false) := by decide

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文
第十八条　市、县（市）区人民政府应当在房屋征收决定作出后三日内予以公告。房屋征收决定自公告之日起生效。公告应当载明以下内容：
（一）征收的目的和依据；
（二）征收项目公共利益属性论证结果；
（三）征收的地点和范围；
（四）征收补偿方案；
（五）房屋征收部门及房屋征收实施单位名称；
（六）征收办公地点和联系方式；
（七）监督举报方式；
（八）申请行政复议、提起行政诉讼的权利；
（九）其他应当公告的事项。
市、县（市）区人民政府及房屋征收部门应当做好房屋征收与补偿的宣传、解释工作。
区房屋征收决定及征收补偿方案应当报市房屋征收部门备案。
被征收人对房屋征收决定不服的，可以依法申请行政复议，也可以依法提起行政诉讼。
房屋被依法征收的，征收范围内的国有土地使用权依法收回。
日数余量 · 「三日内」
-/
def check_71d2fef7b361_18 := remaining .day 3
theorem rule_71d2fef7b361_18 (used : Nat) :
    (∃ r : Int, check_71d2fef7b361_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_71d2fef7b361_18 .day 2, check_71d2fef7b361_18 .day 3, check_71d2fef7b361_18 .day 4, check_71d2fef7b361_18 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文
第四十条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_71d2fef7b361_40 := reached 20210701
theorem rule_71d2fef7b361_40 (d : Nat) (h : check_71d2fef7b361_40 d) (later : Nat) (le : d ≤ later) :
    check_71d2fef7b361_40 later := reached_later h le
example : ¬ check_71d2fef7b361_40 20210630 ∧ check_71d2fef7b361_40 20210701 := by
  unfold check_71d2fef7b361_40 reached
  decide

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文
第二十三条　地名标志有下列情形之一的，地名标志管理部门应当进行修复、更换或者调整：
（一）破损、缺失或者字迹不清、残缺不全；
（二）未使用标准地名；
（三）样式、规格、书写不符合国家标准；
（四）设置位置不规范；
（五）其他依法应当修复、更换或者调整的。
任一情形 · 「地名标志有下列情形之一的，地名标志管理部门应当进行修复、更换或者调整：」
-/
def check_9a81fb0719e0_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9a81fb0719e0_23 (x1 x2 x3 x4 x5 : Bool) :
    check_9a81fb0719e0_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9a81fb0719e0_23, and_assoc]
example : (check_9a81fb0719e0_23 false false false false false, check_9a81fb0719e0_23 false false false false true, check_9a81fb0719e0_23 true false false false false) =
    (false, true, true) := by decide

/- 《长春市地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7
原文
第六条　从事地震安全性评价的单位应当具备下列条件：
（一）有与从事地震安全性评价相适应的地震学、地震地质学、工程地震学方面的专业技术人员；
（二）有从事地震安全性评价的技术条件。
全部条件 · 「从事地震安全性评价的单位应当具备下列条件：」
-/
def check_2a6b89065aaa_6 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_2a6b89065aaa_6 (x1 x2 : Bool) :
    check_2a6b89065aaa_6 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_2a6b89065aaa_6]
example : (check_2a6b89065aaa_6 true true, check_2a6b89065aaa_6 true false, check_2a6b89065aaa_6 false true) =
    (true, false, false) := by decide

/- 《长春市地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7
原文
第十四条　违反本条例，地震安全性评价单位有下列行为之一的，由市、县（市）、双阳区、九台区建设主管部门责令改正，没收违法所得，并处一万元以上五万元以下的罚款：
（一）以其他地震安全性评价单位的名义承揽地震安全性评价业务的；
（二）允许其他单位以本单位名义承揽地震安全性评价业务的。
任一情形 · 「违反本条例，地震安全性评价单位有下列行为之一的，由市、县（市）、双阳区、九台区建设主管部门责令改正，没收违法所得，并处一万元以上五万元以下的罚款：」
-/
def check_2a6b89065aaa_14 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_2a6b89065aaa_14 (x1 x2 : Bool) :
    check_2a6b89065aaa_14 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_2a6b89065aaa_14]
example : (check_2a6b89065aaa_14 false false, check_2a6b89065aaa_14 false true, check_2a6b89065aaa_14 true false) =
    (false, true, true) := by decide

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文
第四十九条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_913c11d90d70_49 := reached 20230101
theorem rule_913c11d90d70_49 (d : Nat) (h : check_913c11d90d70_49 d) (later : Nat) (le : d ≤ later) :
    check_913c11d90d70_49 later := reached_later h le
example : ¬ check_913c11d90d70_49 20221231 ∧ check_913c11d90d70_49 20230101 := by
  unfold check_913c11d90d70_49 reached
  decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第二十八条　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当向城乡规划主管部门申请核发选址意见书。城乡规划主管部门自受理申请之日起十日内审查完毕。对符合城乡规划的，核发建设项目选址意见书；对不符合的，不予核发并书面说明理由。
前款规定以外的建设项目不需要申请选址意见书。
日数余量 · 「自受理申请之日起十日内」
-/
def check_5152916e18a2_28 := remaining .day 10
theorem rule_5152916e18a2_28 (used : Nat) :
    (∃ r : Int, check_5152916e18a2_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5152916e18a2_28 .day 9, check_5152916e18a2_28 .day 10, check_5152916e18a2_28 .day 11, check_5152916e18a2_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第三十条　在城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，经有关部门批准、核准、备案后，建设单位应当向城乡规划主管部门申请办理建设用地规划许可证。
城乡规划主管部门应当自受理之日起二十日内审查完毕，依据控制性详细规划核定建设用地的位置、面积、允许建设的范围，提出建设用地规划条件、依法应当配套的工程和管线综合设计条件等，核发建设用地规划许可证，确定建设项目是否需要编制修建性详细规划。
日数余量 · 「自受理之日起二十日内」
-/
def check_5152916e18a2_30 := remaining .day 20
theorem rule_5152916e18a2_30 (used : Nat) :
    (∃ r : Int, check_5152916e18a2_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_5152916e18a2_30 .day 19, check_5152916e18a2_30 .day 20, check_5152916e18a2_30 .day 21, check_5152916e18a2_30 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第三十三条　以出让方式取得国有土地使用权的建设项目，在签订国有土地使用权出让合同后，建设单位应当持建设项目的批准、核准、备案文件和国有土地使用权出让合同向城乡规划主管部门领取建设用地规划许可证。
城乡规划主管部门应当自受理之日起十日内审查完毕。对符合规划条件的，通知建设单位领取建设用地规划许可证；对不符合的，书面说明理由。
城乡规划主管部门不得在建设用地规划许可证中，擅自改变作为国有土地使用权出让合同组成部分的规划条件。
日数余量 · 「自受理之日起十日内」
-/
def check_5152916e18a2_33 := remaining .day 10
theorem rule_5152916e18a2_33 (used : Nat) :
    (∃ r : Int, check_5152916e18a2_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5152916e18a2_33 .day 9, check_5152916e18a2_33 .day 10, check_5152916e18a2_33 .day 11, check_5152916e18a2_33 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第四十条　在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的，建设单位或者个人应当向城乡规划主管部门或者省人民政府确定的镇人民政府申请办理建设工程规划许可证。
申请办理建设工程规划许可证，应当提交建设用地规划许可证、建设用地批准手续和建设工程设计方案等材料。需要建设单位编制修建性详细规划的建设项目，还应当提交修建性详细规划。对符合控制性详细规划和规划条件的，由城乡规划主管部门或者省人民政府确定的镇人民政府核发建设工程规划许可证。
城乡规划主管部门或者省人民政府确定的镇人民政府应当自受理之日起二十日内审查完毕。对符合建设用地规划许可内容以及规划条件要求的，核发建设工程规划许可证；对不符合的，出具建筑设计方案修改通知书或者管网综合规划设计修改通知书，建设单位或者个人修改后重新申报建设工程规划许可证。
不需要使用专有土地的道路、地下管线、架空线路和其他构筑物，经土地使用权人同意，可不提交使用土地的有关证明文件。
日数余量 · 「自受理之日起二十日内」
-/
def check_5152916e18a2_40 := remaining .day 20
theorem rule_5152916e18a2_40 (used : Nat) :
    (∃ r : Int, check_5152916e18a2_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_5152916e18a2_40 .day 19, check_5152916e18a2_40 .day 20, check_5152916e18a2_40 .day 21, check_5152916e18a2_40 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第四十三条　经审定的修建性详细规划、建设工程设计方案应当作为建设工程规划许可证的附件。
城乡规划主管部门或者省人民政府确定的镇人民政府应当将审定的修建性详细规划、建设工程设计方案的总平面图和有特殊规划要求的建筑单体设计方案，自审定之日起二十日内依法在政府网站予以公布。涉及保密内容的除外。
日数余量 · 「自审定之日起二十日内」
-/
def check_5152916e18a2_43 := remaining .day 20
theorem rule_5152916e18a2_43 (used : Nat) :
    (∃ r : Int, check_5152916e18a2_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_5152916e18a2_43 .day 19, check_5152916e18a2_43 .day 20, check_5152916e18a2_43 .day 21, check_5152916e18a2_43 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第五十二条　在城市、镇规划区内进行临时建设的，建设单位或者个人应当向城乡规划主管部门申请办理临时建设工程规划许可证。
城乡规划主管部门应当自受理之日起十日内审查完毕。临时建设影响近期建设规划或者控制性详细规划的实施以及交通、市容、安全等的，城乡规划主管部门不得批准。临时建设工程规划许可证自核发之日起满六个月未开工的自行失效。
临时建（构）筑物批准使用期限不得超过两年。确需延期的，应当在有效期限届满三十日前向城乡规划主管部门提出申请；经审查同意后，城乡规划主管部门重新核发临时建设工程规划许可证。延期限于一次，延长期限不超过两年。临时建（构）筑物批准的使用期满，或者因实施城乡规划需要拆除的，使用人应当自行拆除。
经城乡规划主管部门批准建设的临时建筑物、构筑物不得转让、出租、抵押或者擅自改变使用性质。
日数余量 · 「自受理之日起十日内」
-/
def check_5152916e18a2_52 := remaining .day 10
theorem rule_5152916e18a2_52 (used : Nat) :
    (∃ r : Int, check_5152916e18a2_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5152916e18a2_52 .day 9, check_5152916e18a2_52 .day 10, check_5152916e18a2_52 .day 11, check_5152916e18a2_52 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第五十六条　建设工程开工前，建设单位或者个人应当委托具有相应资质的测绘单位进行定位、放线。测绘单位应当按照建设工程规划许可证的要求实地放线、出具真实的竣工规划测量报告以及附图。
定位、放线后建设单位或者个人应当持书面申请、定位、放线测量报告等相关材料向城乡规划主管部门申请验线。城乡规划主管部门应当自接到书面申请之日起五日内现场核验放线情况。
日数余量 · 「自接到书面申请之日起五日内」
-/
def check_5152916e18a2_56 := remaining .day 5
theorem rule_5152916e18a2_56 (used : Nat) :
    (∃ r : Int, check_5152916e18a2_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_5152916e18a2_56 .day 4, check_5152916e18a2_56 .day 5, check_5152916e18a2_56 .day 6, check_5152916e18a2_56 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第五十七条　建设工程竣工验收前，建设单位或者个人应当向城乡规划主管部门提交书面申请、建设工程竣工测绘图等相关材料办理规划核实手续。在建工程发生转让的，建设单位或者个人还需提供国有土地使用权转让合同、土地主管部门核发的变更后的土地使用权证书和建设开发主管部门的意见办理规划核实手续，原有建设用地规划许可证和建设工程规划许可证继续有效。
城乡规划主管部门应当自受理规划核实申请之日起十日内，根据规划条件、建设工程规划许可证的要求和监督检查情况进行核实，对符合要求的，出具建设工程竣工规划核实通知书；对不符合要求的，出具整改通知书。建设单位或者个人按照整改通知书的要求整改完毕后，重新申请办理规划核实手续。
建设工程未经核实或者未通过规划核实的，建设单位不得组织竣工验收，产权登记机关不予办理产权登记手续。
日数余量 · 「自受理规划核实申请之日起十日内」
-/
def check_5152916e18a2_57 := remaining .day 10
theorem rule_5152916e18a2_57 (used : Nat) :
    (∃ r : Int, check_5152916e18a2_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5152916e18a2_57 .day 9, check_5152916e18a2_57 .day 10, check_5152916e18a2_57 .day 11, check_5152916e18a2_57 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第六十一条　进行乡村公共设施、公益事业和农村集中居民点建设，应当按照以下程序办理乡村建设规划许可证：
（一）建设单位或者个人持书面申请、拟建位置、村民委员会意见以及土地主管部门同意用地的预审意见等有关材料向乡（镇）人民政府提出申请，乡（镇）人民政府应当自收到申请材料之日起五日内作出是否受理的决定；
（二）乡（镇）人民政府同意受理的，自受理之日起五日内提出初步意见，报城乡规划主管部门；乡（镇）人民政府不同意受理的，书面说明理由；
（三）城乡规划主管部门对建设项目进行审查，审查同意的，确定规划设计要求，并在十日内书面通知申请人；经审查不同意的，书面说明理由；
（四）申请人在规定时间内委托具有资质的设计单位进行设计，持建筑施工图或者市政工程施工图以及环保、消防等部门出具的有关文件报城乡规划主管部门。符合乡、村庄规划要求的，城乡规划主管部门在十日内核发乡村建设规划许可证。
日数余量 · 「自收到申请材料之日起五日内」
-/
def check_5152916e18a2_61 := remaining .day 5
theorem rule_5152916e18a2_61 (used : Nat) :
    (∃ r : Int, check_5152916e18a2_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_5152916e18a2_61 .day 4, check_5152916e18a2_61 .day 5, check_5152916e18a2_61 .day 6, check_5152916e18a2_61 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第六十二条　农村村民申请住宅建设的，应当持户口簿、村民委员会意见、拟建位置以及宅基地登记证明等材料向乡（镇）人民政府提出申请。
乡（镇）人民政府自收到申请材料之日起十日内审核完毕。审核同意的，将相关材料报城乡规划主管部门；审核不同意的，书面告知申请人。
城乡规划主管部门自受理之日起二十日内审查完毕。对符合乡、村庄规划要求的，核发乡村建设规划许可证；对不符合的，书面说明理由。
日数余量 · 「自收到申请材料之日起十日内」
-/
def check_5152916e18a2_62 := remaining .day 10
theorem rule_5152916e18a2_62 (used : Nat) :
    (∃ r : Int, check_5152916e18a2_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5152916e18a2_62 .day 9, check_5152916e18a2_62 .day 10, check_5152916e18a2_62 .day 11, check_5152916e18a2_62 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第六十四条　建设单位应当按照乡村建设规划许可证要求组织放线。建设工程基础轴线放线时，建设单位应当书面通知城乡规划主管部门。城乡规划主管部门应当自接到书面申请之日起五日内现场验线。
农村村民应当按照乡村建设规划许可证要求放线，并由乡（镇）人民政府组织验线。
在乡、村庄规划区内建设工程竣工交付使用前，建设单位或者个人应当向城乡规划主管部门申请办理规划核实手续。城乡规划主管部门应当自受理规划核实申请之日起十日内，根据乡、村庄规划、乡村建设规划许可证的要求和监督检查情况进行核实，对符合要求的，出具建设工程竣工规划核实通知书；对不符合要求的，出具整改通知书。建设单位或者个人按照整改通知书的要求整改完毕后，重新申请办理规划核实手续。
建设工程未经核实或者未通过规划核实的，建设单位或者个人不得组织竣工验收，产权登记机关不予办理产权登记手续。
日数余量 · 「自接到书面申请之日起五日内」
-/
def check_5152916e18a2_64 := remaining .day 5
theorem rule_5152916e18a2_64 (used : Nat) :
    (∃ r : Int, check_5152916e18a2_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_5152916e18a2_64 .day 4, check_5152916e18a2_64 .day 5, check_5152916e18a2_64 .day 6, check_5152916e18a2_64 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第七十四条　建设单位未在项目施工现场设置建设工程规划公示牌或者公示内容不完整的，由城乡规划主管部门责令限期改正，逾期不改正的，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_5152916e18a2_74 := inBand 500000 1000000
theorem rule_5152916e18a2_74 (fen : Nat) :
    check_5152916e18a2_74 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_5152916e18a2_74 499999, check_5152916e18a2_74 500000, check_5152916e18a2_74 1000000, check_5152916e18a2_74 1000001) =
    (false, true, true, false) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第七十五条　建设单位未经城乡规划主管部门验线，擅自开工建设的，由城乡规划主管部门责令停止建设，并处以一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_5152916e18a2_75 := inBand 1000000 2000000
theorem rule_5152916e18a2_75 (fen : Nat) :
    check_5152916e18a2_75 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_5152916e18a2_75 999999, check_5152916e18a2_75 1000000, check_5152916e18a2_75 2000000, check_5152916e18a2_75 2000001) =
    (false, true, true, false) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第七十六条　建设单位未在建设工程竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料的，由城乡规划主管部门责令限期补报；逾期不补报的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_5152916e18a2_76 := inBand 1000000 5000000
theorem rule_5152916e18a2_76 (fen : Nat) :
    check_5152916e18a2_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5152916e18a2_76 999999, check_5152916e18a2_76 1000000, check_5152916e18a2_76 5000000, check_5152916e18a2_76 5000001) =
    (false, true, true, false) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第八十条　建设单位或者个人有下列行为之一的，由城乡规划主管部门责令限期拆除，可以并处临时建设工程造价一倍以下的罚款：
（一）未经批准进行临时建设的；
（二）未按照批准内容进行临时建设的；
（三）临时建筑物、构筑物超过批准期限不拆除的。
任一情形 · 「建设单位或者个人有下列行为之一的，由城乡规划主管部门责令限期拆除，可以并处临时建设工程造价一倍以下的罚款：」
-/
def check_5152916e18a2_80 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5152916e18a2_80 (x1 x2 x3 : Bool) :
    check_5152916e18a2_80 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5152916e18a2_80, and_assoc]
example : (check_5152916e18a2_80 false false false, check_5152916e18a2_80 false false true, check_5152916e18a2_80 true false false) =
    (false, true, true) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文
第二十条　建设单位组织竣工验收时，应当通知供热经营企业参加。
供热设施未经验收或者验收不合格的，不得交付使用。
供热设施验收合格的，建设单位应当于验收合格之日起十五日内将验收资料报所在地的区城市供热主管部门备案。
日数余量 · 「十五日内」
-/
def check_50454684dd2d_20 := remaining .day 15
theorem rule_50454684dd2d_20 (used : Nat) :
    (∃ r : Int, check_50454684dd2d_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_50454684dd2d_20 .day 14, check_50454684dd2d_20 .day 15, check_50454684dd2d_20 .day 16, check_50454684dd2d_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文
第二十二条　城市供热经营实行许可制度。
供热经营企业应当具备下列条件：
（一）有稳定、安全的热源；
（二）有与供热规模相适应且符合国家节能环保标准的供热设施、设备；
（三）有与其经营规模相适应的资金，有固定的经营场所、健全的服务和安全管理制度；
（四）有具备相应的从业资格的供热技术人员和安全管理人员；
（五）法律、法规规定的其他条件。
全部条件 · 「供热经营企业应当具备下列条件：」
-/
def check_50454684dd2d_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_50454684dd2d_22 (x1 x2 x3 x4 x5 : Bool) :
    check_50454684dd2d_22 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_50454684dd2d_22, and_assoc]
example : (check_50454684dd2d_22 true true true true true, check_50454684dd2d_22 true true true true false, check_50454684dd2d_22 false true true true true) =
    (true, false, false) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文
第二十九条　供热经营企业不得有下列行为：
（一）擅自转让、出租供热经营项目；
（二）擅自将运行的主要供热设施变卖；
（三）擅自停业、歇业、弃管；
（四）擅自推迟供热、提前停热、中途停热；
（五）擅自转让、移交、接管供热设施、供热区域；
（六）法律、法规禁止的其他行为。
禁止行为 · 「供热经营企业不得有下列行为：」
-/
def check_50454684dd2d_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_50454684dd2d_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_50454684dd2d_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_50454684dd2d_29, and_assoc]
example : (check_50454684dd2d_29 false false false false false false, check_50454684dd2d_29 false false false false false true, check_50454684dd2d_29 true false false false false false) =
    (false, true, true) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文
第三十七条　热用户不得有下列行为：
（一）擅自改动室内供热设施，影响供热质量；
（二）擅自安装循环泵；
（三）擅自移动、拆除供热阀门及铅封等；
（四）排放和取用供热设施内的循环水或者蒸汽；
（五）阻碍供热经营企业对供热设施进行维护、管理；
（六）擅自扩大供热面积；
（七）其他影响供热设施正常运行和其他热用户用热质量的行为。
禁止行为 · 「热用户不得有下列行为：」
-/
def check_50454684dd2d_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_50454684dd2d_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_50454684dd2d_37 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_50454684dd2d_37, and_assoc]
example : (check_50454684dd2d_37 false false false false false false false, check_50454684dd2d_37 false false false false false false true, check_50454684dd2d_37 true false false false false false false) =
    (false, true, true) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文
第三十九条　热用户可以申请停止或者恢复用热。热用户应当在每年九月二十日前到供热经营企业办理停止或者恢复整个供热期用热的手续。
有下列情形之一的，热用户不得申请停止用热：
（一）非分户供热的；
（二）新建住宅在供热设施保修期内未办理入住手续的；
（三）其他可能危害公共设施运行安全的情形。
任一情形 · 「有下列情形之一的，热用户不得申请停止用热：」
-/
def check_50454684dd2d_39 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_50454684dd2d_39 (x1 x2 x3 : Bool) :
    check_50454684dd2d_39 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_50454684dd2d_39, and_assoc]
example : (check_50454684dd2d_39 false false false, check_50454684dd2d_39 false false true, check_50454684dd2d_39 true false false) =
    (false, true, true) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文
第五十三条　违反本条例规定，建设单位未按照市城市供热主管部门确定的供热方案配套建设供热设施的，由市城市供热主管部门给予警告，责令限期改正；逾期不改正的，处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_50454684dd2d_53 := inBand 3000000 10000000
theorem rule_50454684dd2d_53 (fen : Nat) :
    check_50454684dd2d_53 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_50454684dd2d_53 2999999, check_50454684dd2d_53 3000000, check_50454684dd2d_53 10000000, check_50454684dd2d_53 10000001) =
    (false, true, true, false) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文
第五十五条　违反本条例规定，供热经营企业擅自变更城市供热专项规划确定的供热区域和供热方式的，由城市供热主管部门责令改正，并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_50454684dd2d_55 := inBand 1000000 3000000
theorem rule_50454684dd2d_55 (fen : Nat) :
    check_50454684dd2d_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_50454684dd2d_55 999999, check_50454684dd2d_55 1000000, check_50454684dd2d_55 3000000, check_50454684dd2d_55 3000001) =
    (false, true, true, false) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文
第五十六条　违反本条例规定，供热经营企业未按照有关规定配套建设调峰锅炉的，由市城市供热主管部门责令按规定建设，并处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_50454684dd2d_56 := inBand 3000000 5000000
theorem rule_50454684dd2d_56 (fen : Nat) :
    check_50454684dd2d_56 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_50454684dd2d_56 2999999, check_50454684dd2d_56 3000000, check_50454684dd2d_56 5000000, check_50454684dd2d_56 5000001) =
    (false, true, true, false) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文
第五十八条　违反本条例规定，未取得供热经营许可证擅自经营供热的，由城市供热主管部门责令停止经营，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_50454684dd2d_58 := inBand 5000000 10000000
theorem rule_50454684dd2d_58 (fen : Nat) :
    check_50454684dd2d_58 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_50454684dd2d_58 4999999, check_50454684dd2d_58 5000000, check_50454684dd2d_58 10000000, check_50454684dd2d_58 10000001) =
    (false, true, true, false) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文
第五十九条　违反本条例规定，热用户有下列行为之一的，由城市供热主管部门予以警告，并责令限期改正，逾期不改正的，对个人处以五百元以上三千元以下罚款；对单位处以三千元以上一万元以下罚款；造成经济损失的，应当依法赔偿：
（一）擅自改动室内供热设施，确实影响供热质量的；
（二）擅自安装循环泵的；
（三）擅自移动、拆除供热阀门及铅封的；
（四）排放和取用供热设施内的循环水或者蒸汽的；
（五）阻碍供热经营企业对供热设施进行维护、管理的；
（六）擅自扩大供热面积的。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_50454684dd2d_59 := inBand 50000 300000
theorem rule_50454684dd2d_59 (fen : Nat) :
    check_50454684dd2d_59 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_50454684dd2d_59 49999, check_50454684dd2d_59 50000, check_50454684dd2d_59 300000, check_50454684dd2d_59 300001) =
    (false, true, true, false) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文
第六十条　违反本条例规定，故意损坏或者擅自拆改、移动公共供热设施的，由城市供热主管部门责令限期改正；逾期未改正的，对个人处以五百元以上三千元以下的罚款，对单位处以三千元以上一万元以下的罚款；造成经济损失的，应当依法赔偿。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_50454684dd2d_60 := inBand 50000 300000
theorem rule_50454684dd2d_60 (fen : Nat) :
    check_50454684dd2d_60 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_50454684dd2d_60 49999, check_50454684dd2d_60 50000, check_50454684dd2d_60 300000, check_50454684dd2d_60 300001) =
    (false, true, true, false) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文
第六十一条　违反本条例规定，在供热设施安全保护范围内有下列行为之一的，由城市供热主管部门责令停止危害行为，未造成供热设施损坏但拒不停止危害行为的，可处两千元罚款；造成供热设施损坏的，除责令赔偿外，可处五千元以上三万元以下罚款：
（一）在规定的供热设施安全间距范围内，擅自修建建（构）筑物或从事挖掘、打桩、爆破等活动；
（二）向供热阀门井、管、沟排放污水或倾倒垃圾、残液；
（三）其他影响城市供热设施安全的行为。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_50454684dd2d_61 := inBand 500000 3000000
theorem rule_50454684dd2d_61 (fen : Nat) :
    check_50454684dd2d_61 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_50454684dd2d_61 499999, check_50454684dd2d_61 500000, check_50454684dd2d_61 3000000, check_50454684dd2d_61 3000001) =
    (false, true, true, false) := by decide

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文
第四十四条　违反本条例第十七条规定，经营企业以外的单位或者个人擅自从事线路运营的，由交通运输主管部门责令停止运营，没收违法所得，并处违法所得一倍以上五倍以下的罚款；没有违法所得或者违法所得不足一万元的，处一万元以上五万元以下的罚款。
经营企业将其运营的城市公共汽电车运营线路转让、出租或者变相转让、出租给他人运营的，由交通运输主管部门责令改正，并依照前款规定处罚。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_73c706626289_44 := inBand 1000000 5000000
theorem rule_73c706626289_44 (fen : Nat) :
    check_73c706626289_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_73c706626289_44 999999, check_73c706626289_44 1000000, check_73c706626289_44 5000000, check_73c706626289_44 5000001) =
    (false, true, true, false) := by decide

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文
第四十五条　违反本条例第二十条规定，经营企业擅自变更运营线路、停靠站点、运营时间的，由交通运输主管部门责令改正；拒不改正的，处一万元以上五万元以下的罚款。
经营企业擅自中断运营服务的，由交通运输主管部门责令改正；拒不改正的，处五万元以上二十万元以下的罚款。
经营企业因特殊原因变更运营线路、停靠站点、运营时间或者暂时中断运营服务，未按照规定向社会公告并向交通运输主管部门报告的，由交通运输主管部门责令改正，可以处一万元以下的罚款。
违反本条例第二十三条第一款，经营企业未经市、县（市）、双阳区、九台区人民政府同意终止运营服务的，由交通运输主管部门责令改正；拒不改正的，处十万元以上五十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_73c706626289_45 := inBand 1000000 5000000
theorem rule_73c706626289_45 (fen : Nat) :
    check_73c706626289_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_73c706626289_45 999999, check_73c706626289_45 1000000, check_73c706626289_45 5000000, check_73c706626289_45 5000001) =
    (false, true, true, false) := by decide

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文
第四十九条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_73c706626289_49 := reached 20250901
theorem rule_73c706626289_49 (d : Nat) (h : check_73c706626289_49 d) (later : Nat) (le : d ≤ later) :
    check_73c706626289_49 later := reached_later h le
example : ¬ check_73c706626289_49 20250831 ∧ check_73c706626289_49 20250901 := by
  unfold check_73c706626289_49 reached
  decide

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文
第十一条　出租汽车经营企业应当具备下列条件：
（一）有符合规定要求的客运车辆或者与之相应的资金；
（二）有与经营规模相适应的停车场地和固定的经营场所；
（三）有与业务、安全服务等方面相适应的管理人员；
（四）有与经营方式相配套的经营管理制度；
（五）有独立承担民事责任的能力；
（六）符合其他有关规定的条件。
全部条件 · 「出租汽车经营企业应当具备下列条件：」
-/
def check_8fad988accee_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_8fad988accee_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8fad988accee_11 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_8fad988accee_11, and_assoc]
example : (check_8fad988accee_11 true true true true true true, check_8fad988accee_11 true true true true true false, check_8fad988accee_11 false true true true true true) =
    (true, false, false) := by decide

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文
第十二条　出租汽车个体业户应当具备下列条件：
（一）有符合规定要求的客运车辆；
（二）有独立承担民事责任的能力；
（三）符合其他有关规定的条件。
全部条件 · 「出租汽车个体业户应当具备下列条件：」
-/
def check_8fad988accee_12 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_8fad988accee_12 (x1 x2 x3 : Bool) :
    check_8fad988accee_12 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_8fad988accee_12, and_assoc]
example : (check_8fad988accee_12 true true true, check_8fad988accee_12 true true false, check_8fad988accee_12 false true true) =
    (true, false, false) := by decide

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文
第十三条　从事出租汽车营运的驾驶员应当具备下列条件：
（一）有本市常住户口或者暂住证；
（二）有符合规定的机动车驾驶证并有2年以上驾龄；
（三）出租汽车从业人员经职业培训并考核合格。
全部条件 · 「从事出租汽车营运的驾驶员应当具备下列条件：」
-/
def check_8fad988accee_13 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_8fad988accee_13 (x1 x2 x3 : Bool) :
    check_8fad988accee_13 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_8fad988accee_13, and_assoc]
example : (check_8fad988accee_13 true true true, check_8fad988accee_13 true true false, check_8fad988accee_13 false true true) =
    (true, false, false) := by decide

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文
第二十四条　乘客遇有下列情形之一时，可以拒绝支付车费：
（一）无计价器或者有计价器不使用的；
（二）不出具出租汽车专用发票的；
（三）在基础里程内车辆发生故障无法完成运送服务的；
（四）未经乘客允许搭载他人的；
（五）中途逐客的。
任一情形 · 「乘客遇有下列情形之一时，可以拒绝支付车费：」
-/
def check_8fad988accee_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8fad988accee_24 (x1 x2 x3 x4 x5 : Bool) :
    check_8fad988accee_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8fad988accee_24, and_assoc]
example : (check_8fad988accee_24 false false false false false, check_8fad988accee_24 false false false false true, check_8fad988accee_24 true false false false false) =
    (false, true, true) := by decide

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文
第二十九条　出租汽车经营企业受理投诉后，应当在10日内作出答复；投诉者对答复有异议的，可以向出租汽车管理办公室投诉。
出租汽车管理办公室受理的投诉，一般应当在受理之日起30日内处理完毕；情况复杂的，可以在90日内处理完毕。
日数余量 · 「10日内」
-/
def check_8fad988accee_29 := remaining .day 10
theorem rule_8fad988accee_29 (used : Nat) :
    (∃ r : Int, check_8fad988accee_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8fad988accee_29 .day 9, check_8fad988accee_29 .day 10, check_8fad988accee_29 .day 11, check_8fad988accee_29 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文
第三十条　违反本条例有关规定的，由出租汽车管理办公室按照下列规定予以处罚。
（一）违反第十条第一款规定的，责令其停止违法行为，暂扣车辆，进行证据保全，没收违法所得，并处以5000元以上20000元以下罚款；
（二）违反第十六条规定的，处以2000元以上5000元以下罚款；
（三）违反第十八条第（四）、（六）、（七）项规定之一的，给予警告，并对出租汽车经营企业处以500元以上1000以下罚款；对个体业户处以100元以上200元以下罚款；
（四）违反第十九条第（一）、（三）、（五）、（七）、（八）、（十二）项规定之一的，给予警告，并视情节对驾驶员处以50元以上300元以下的罚款；
（五）违反第十九条第（四）、（六）项规定之一的，给予警告，并对驾驶员处以1000元以上2000元以下罚款；
（六）违反第二十条规定之一的，责令限期改正，并对经营者处以50元以上200元以下的罚款；
（七）违反第二十一条规定的，责令限期改正，没收顶灯、计价器，并对租赁车辆处以50元以上200元以下罚款，对非出租汽车处以3000元以下罚款；
（八）违反第二十二条规定，擅自安装、维修计价器或者所安装计价器未经出租汽车管理办公室选定的，处以1000元以上3000元以下罚款；
（九）违反第二十六条第二款规定的，对当事人处以5000元以上10000元以下罚款。
违反第十八条第（八）项、第十九条第（十一）项规定的，由有关部门依照法律法规的规定处罚。
构成犯罪的，依法追究刑事责任。
罚款区间 · 「5000元以上20000元以下罚款」
-/
def check_8fad988accee_30 := inBand 500000 2000000
theorem rule_8fad988accee_30 (fen : Nat) :
    check_8fad988accee_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8fad988accee_30 499999, check_8fad988accee_30 500000, check_8fad988accee_30 2000000, check_8fad988accee_30 2000001) =
    (false, true, true, false) := by decide

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文
第十二条　建设单位应当自建设工程竣工验收合格之日起三个月内，向城建档案管理机构报送一套符合国家、省有关规定和标准、规范要求的建设工程档案。凡建设工程档案不齐全的，应当限期补充。
地下建（构）筑物、管线工程竣工验收前，建设单位应当组织竣工测绘，形成竣工测绘成果，并在竣工验收合格之日起十五日内，向城建档案管理机构报送。
列入城建档案管理机构档案接收范围的工程，城建档案管理机构按照建设工程竣工联合验收的规定对建设工程档案进行验收，建设单位按照承诺期限按时移交。
日数余量 · 「十五日内」
-/
def check_36271675561a_12 := remaining .day 15
theorem rule_36271675561a_12 (used : Nat) :
    (∃ r : Int, check_36271675561a_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_36271675561a_12 .day 14, check_36271675561a_12 .day 15, check_36271675561a_12 .day 16, check_36271675561a_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文
第十六条　城建档案管理机构在收到符合规定的建设工程档案后，应当在五个工作日内向建设单位核发建设工程档案接收和移交证明书。
工作日数余量 · 「五个工作日内」
-/
def check_36271675561a_16 := remaining .workday 5
theorem rule_36271675561a_16 (used : Nat) :
    (∃ r : Int, check_36271675561a_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_36271675561a_16 .workday 4, check_36271675561a_16 .workday 5, check_36271675561a_16 .workday 6, check_36271675561a_16 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文
第三十一条　违反本条例第十二条第一款和第二款、第十四条、第十五条第一款规定逾期未报送档案的，由建设主管部门责令改正，并按照下列规定予以处罚：
（一）逾期三个月以下的，处一万元以上三万元以下罚款;
（二）逾期三个月以上六个月以下的，处三万元以上五万元以下罚款;
（三）逾期六个月以上九个月以下的，处五万元以上八万元以下罚款；
（四）逾期九个月以上的，处八万元以上十万元以下罚款;
给予单位罚款处罚的，对单位直接负责的主管人员处单位罚款额的百分之五以上百分之十以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_36271675561a_31 := inBand 1000000 3000000
theorem rule_36271675561a_31 (fen : Nat) :
    check_36271675561a_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_36271675561a_31 999999, check_36271675561a_31 1000000, check_36271675561a_31 3000000, check_36271675561a_31 3000001) =
    (false, true, true, false) := by decide

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文
第三十六条　本条例自2022年1月 1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_36271675561a_36 := reached 20220101
theorem rule_36271675561a_36 (d : Nat) (h : check_36271675561a_36 d) (later : Nat) (le : d ≤ later) :
    check_36271675561a_36 later := reached_later h le
example : ¬ check_36271675561a_36 20211231 ∧ check_36271675561a_36 20220101 := by
  unfold check_36271675561a_36 reached
  decide

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文
第八条　申请办理房地产交易相关手续存在申请材料不齐全或者不符合法定形式的，住房保障和房屋管理部门应当当场一次性告知当事人需补正的全部内容。因需要核实情况无法当场告知的，应当在五日内一次性告知当事人需补正的全部内容，逾期不告知的，自收到申请材料之日起即为受理。
日数余量 · 「五日内」
-/
def check_264a0976f5e9_8 := remaining .day 5
theorem rule_264a0976f5e9_8 (used : Nat) :
    (∃ r : Int, check_264a0976f5e9_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_264a0976f5e9_8 .day 4, check_264a0976f5e9_8 .day 5, check_264a0976f5e9_8 .day 6, check_264a0976f5e9_8 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文
第十九条　房地产开发企业申请办理商品房预售许可证明，应当提交下列材料：
（一）商品房预售许可申请表；
（二）营业执照和资质等级证书；
（三）按提供的预售商品房计算，投入开发建设的资金占工程建设总投资的比例符合规定条件的证明；
（四）不动产权证书（土地使用权证书）；
（五）建设工程规划许可证、建筑工程施工许可证；
（六）工程施工合同及关于施工进度的说明；
（七）商品房预售方案。预售方案应当说明预售商品房的位置、面积、竣工交付日期等内容，并应当附预售商品房分层平面图。
住房保障和房屋管理部门应当自收到商品房预售申请之日起十日内作出同意预售或者不同意预售的书面决定。同意预售的，应当核发商品房预售许可证明；不同意预售的，应当说明理由。
日数余量 · 「自收到商品房预售申请之日起十日内」
-/
def check_264a0976f5e9_19 := remaining .day 10
theorem rule_264a0976f5e9_19 (used : Nat) :
    (∃ r : Int, check_264a0976f5e9_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_264a0976f5e9_19 .day 9, check_264a0976f5e9_19 .day 10, check_264a0976f5e9_19 .day 11, check_264a0976f5e9_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文
第二十一条　商品房现售，应当符合下列条件：
（一）现售商品房的房地产开发企业应当具有企业法人营业执照和房地产开发企业资质证书；
（二）取得不动产权证书（土地使用权证书）或者使用土地的批准文件；
（三）持有建设工程规划许可证和建筑工程施工许可证；
（四）已通过竣工验收；
（五）拆迁安置已经落实；
（六）供水、供电、供热、燃气、通讯等配套基础设施和公共设施具备交付使用条件，其他配套基础设施和公共设施具备交付使用条件或者已确定施工进度和交付日期；
（七）物业管理方案已经落实。
全部条件 · 「商品房现售，应当符合下列条件：」
-/
def check_264a0976f5e9_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_264a0976f5e9_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_264a0976f5e9_21 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_264a0976f5e9_21, and_assoc]
example : (check_264a0976f5e9_21 true true true true true true true, check_264a0976f5e9_21 true true true true true true false, check_264a0976f5e9_21 false true true true true true true) =
    (true, false, false) := by decide

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文
第二十三条　按套内建筑面积或者建筑面积计价的，当事人应当在合同中载明合同约定面积与实测面积发生误差的处理方式。
合同未作约定的，按以下原则处理：
（一）面积误差比绝对值在百分之三以内（含百分之三）的，据实结算房价款；
（二）面积误差比绝对值超出百分之三时，买受人有权退房。买受人退房的，房地产开发企业应当在买受人提出退房之日起三十日内将买受人已付房价款退还给买受人，同时支付已付房价款利息。买受人不退房的，实测面积大于合同约定面积时，面积误差比在百分之三以内（含百分之三）部分的房价款由买受人补足；超出百分之三部分的房价款由房地产开发企业承担，产权归买受人。实测面积小于合同约定面积时，面积误差比绝对值在百分之三以内（含百分之三）部分的房价款由房地产开发企业返还买受人；绝对值超出百分之三部分的房价款由房地产开发企业双倍返还买受人。
面积误差比为实测面积与合同约定面积之差同合同约定面积之比乘以百分之百。
日数余量 · 「三十日内」
-/
def check_264a0976f5e9_23 := remaining .day 30
theorem rule_264a0976f5e9_23 (used : Nat) :
    (∃ r : Int, check_264a0976f5e9_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_264a0976f5e9_23 .day 29, check_264a0976f5e9_23 .day 30, check_264a0976f5e9_23 .day 31, check_264a0976f5e9_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文
第三十条　房屋租赁合同的内容发生变化的，出租人应当在三十日内，到原备案的住房保障和房屋管理部门办理房屋租赁合同备案变更。
日数余量 · 「三十日内」
-/
def check_264a0976f5e9_30 := remaining .day 30
theorem rule_264a0976f5e9_30 (used : Nat) :
    (∃ r : Int, check_264a0976f5e9_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_264a0976f5e9_30 .day 29, check_264a0976f5e9_30 .day 30, check_264a0976f5e9_30 .day 31, check_264a0976f5e9_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文
第四十七条　违反本条例第二十七条规定，将厨房、卫生间、阳台、过道、地下储藏室、车库等非居住空间单独出租用于居住，或者租赁住房不符合规定的单间租住人数上限或者人均最低租住面积标准的，由县（市）、区住房保障和房屋管理部门责令改正，给予警告；拒不改正的，对单位处二万元以上十万元以下的罚款，对个人处二千元以上一万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_264a0976f5e9_47 := inBand 2000000 10000000
theorem rule_264a0976f5e9_47 (fen : Nat) :
    check_264a0976f5e9_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_264a0976f5e9_47 1999999, check_264a0976f5e9_47 2000000, check_264a0976f5e9_47 10000000, check_264a0976f5e9_47 10000001) =
    (false, true, true, false) := by decide

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文
第四十九条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_264a0976f5e9_49 := reached 20250901
theorem rule_264a0976f5e9_49 (d : Nat) (h : check_264a0976f5e9_49 d) (later : Nat) (le : d ≤ later) :
    check_264a0976f5e9_49 later := reached_later h le
example : ¬ check_264a0976f5e9_49 20250831 ∧ check_264a0976f5e9_49 20250901 := by
  unfold check_264a0976f5e9_49 reached
  decide

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文
第八条　开发企业应当自领取营业执照之日起三十日内，向市住房保障和房屋管理主管部门申请二级资质初审，并提交下列材料：
（一）企业资质等级申报表；
（二）企业法人营业执照副本；
（三）专业管理、技术人员的职称证件；
（四）建立质量管理制度、具有质量管理部门及相应质量管理人员等质量保证体系情况说明。
日数余量 · 「自领取营业执照之日起三十日内」
-/
def check_f1305c0c50b3_8 := remaining .day 30
theorem rule_f1305c0c50b3_8 (used : Nat) :
    (∃ r : Int, check_f1305c0c50b3_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f1305c0c50b3_8 .day 29, check_f1305c0c50b3_8 .day 30, check_f1305c0c50b3_8 .day 31, check_f1305c0c50b3_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文
第九条　市住房保障和房屋管理主管部门应当自受理开发企业二级资质申请之日起十五个工作日内提出初审意见，报省住房和城乡建设主管部门。
工作日数余量 · 「自受理开发企业二级资质申请之日起十五个工作日内」
-/
def check_f1305c0c50b3_9 := remaining .workday 15
theorem rule_f1305c0c50b3_9 (used : Nat) :
    (∃ r : Int, check_f1305c0c50b3_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_f1305c0c50b3_9 .workday 14, check_f1305c0c50b3_9 .workday 15, check_f1305c0c50b3_9 .workday 16, check_f1305c0c50b3_9 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文
第十条　房地产开发企业申请二级资质续期的，应当在资质证书有效期届满三十日前提出申请，并提交下列材料：
（一）企业资质等级申报表；
（二）企业法人营业执照副本；
（三）房地产开发企业资质等级证书正、副本；
（四）专业管理、技术人员的职称证件；
（五）近三年已开发经营项目的有关材料；
（六）建立质量管理制度、具有质量管理部门及相应质量管理人员等质量保证体系情况说明。
市住房保障和房屋管理主管部门应当自受理申请之日起十五个工作日内提出初审意见，报省住房和城乡建设主管部门。
工作日数余量 · 「自受理申请之日起十五个工作日内」
-/
def check_f1305c0c50b3_10 := remaining .workday 15
theorem rule_f1305c0c50b3_10 (used : Nat) :
    (∃ r : Int, check_f1305c0c50b3_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_f1305c0c50b3_10 .workday 14, check_f1305c0c50b3_10 .workday 15, check_f1305c0c50b3_10 .workday 16, check_f1305c0c50b3_10 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文
第十一条　开发企业申请注销二级资质的，市住房保障和房屋管理主管部门应当自受理申请之日起十五个工作日内提出初审意见，报省住房和城乡建设主管部门。
工作日数余量 · 「自受理申请之日起十五个工作日内」
-/
def check_f1305c0c50b3_11 := remaining .workday 15
theorem rule_f1305c0c50b3_11 (used : Nat) :
    (∃ r : Int, check_f1305c0c50b3_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_f1305c0c50b3_11 .workday 14, check_f1305c0c50b3_11 .workday 15, check_f1305c0c50b3_11 .workday 16, check_f1305c0c50b3_11 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文
第十二条　二级资质开发企业变更企业名称、法定代表人、注册资本、企业类型、企业地址、营业执照注册号或者分立、合并的，应当在向市场监督管理部门办理变更手续后三十日内，向市住房保障和房屋管理主管部门提出申请。市住房保障和房屋管理主管部门应当提出初审意见，报省住房和城乡建设主管部门办理相关手续。
日数余量 · 「三十日内」
-/
def check_f1305c0c50b3_12 := remaining .day 30
theorem rule_f1305c0c50b3_12 (used : Nat) :
    (∃ r : Int, check_f1305c0c50b3_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f1305c0c50b3_12 .day 29, check_f1305c0c50b3_12 .day 30, check_f1305c0c50b3_12 .day 31, check_f1305c0c50b3_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文
第十九条　依法取得房地产开发项目的开发企业，应当向市住房保障和房屋管理主管部门提交下列资料，申请办理《房地产开发项目资本金审验书》：
（一）国有土地使用权批准文件；
（二）建设用地规划许可证及附图；
（三）建设项目可行性研究报告。
市住房保障和房屋管理主管部门应当自受理开发企业申请之日起十五个工作日内完成项目资本金审验工作，向开发企业出具项目资本金缴存通知书；开发企业将项目资本金存入银行后，持银行证明到市住房保障和房屋管理主管部门领取《房地产开发项目资本金审验书》。
《房地产开发项目资本金审验书》是市发展和改革部门审核项目计划批准文件的依据之一。
工作日数余量 · 「自受理开发企业申请之日起十五个工作日内」
-/
def check_f1305c0c50b3_19 := remaining .workday 15
theorem rule_f1305c0c50b3_19 (used : Nat) :
    (∃ r : Int, check_f1305c0c50b3_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_f1305c0c50b3_19 .workday 14, check_f1305c0c50b3_19 .workday 15, check_f1305c0c50b3_19 .workday 16, check_f1305c0c50b3_19 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文
第二十五条　以出让方式取得土地使用权的房地产开发项目转让的，项目转让人和受让人应当向市住房保障和房屋管理主管部门提交下列资料，申请办理《房地产项目转让书》：
（一）项目转让人和受让人的营业执照、开发企业资质证书；
（二）房地产项目转让合同；
（三）不动产权属证书（国有土地使用证）；
（四）项目计划批准文件；
（五）建设工程规划许可证；
（六）建筑工程施工许可证；
（七）转让人已完成项目开发投资总额百分之二十五以上的证明；
（八）转让人已支付应缴纳前期税费证明；
（九）受让人具备项目剩余投资额百分之二十五以上项目资本金证明；
（十）法律、法规规定的其他资料。
市住房保障和房屋管理主管部门应当自受理之日起十个工作日内对提供的资料予以审核。符合条件的，核发《房地产项目转让书》，当事人持《房地产项目转让书》到发展和改革、规划和自然资源、建设等相关部门办理项目变更手续；不符合条件的，不予核发，告知申请人并书面说明理由。
工作日数余量 · 「自受理之日起十个工作日内」
-/
def check_f1305c0c50b3_25 := remaining .workday 10
theorem rule_f1305c0c50b3_25 (used : Nat) :
    (∃ r : Int, check_f1305c0c50b3_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_f1305c0c50b3_25 .workday 9, check_f1305c0c50b3_25 .workday 10, check_f1305c0c50b3_25 .workday 11, check_f1305c0c50b3_25 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文
第二十八条　开发企业销售商品房，应当使用符合国家规定的商品房买卖合同示范文本。
开发企业应当在商品房买卖合同签订之日起三十日内按照规定到市住房保障和房屋管理主管部门备案。
日数余量 · 「三十日内」
-/
def check_f1305c0c50b3_28 := remaining .day 30
theorem rule_f1305c0c50b3_28 (used : Nat) :
    (∃ r : Int, check_f1305c0c50b3_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f1305c0c50b3_28 .day 29, check_f1305c0c50b3_28 .day 30, check_f1305c0c50b3_28 .day 31, check_f1305c0c50b3_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文
第三十二条　违反本条例第六条第一款、第二款规定，未取得资质等级证书或者超越资质等级从事房地产开发经营的，由市住房保障和房屋管理主管部门责令限期改正，并处五万元以上十万元以下罚款；逾期不改正的，由市场监督管理部门吊销营业执照。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f1305c0c50b3_32 := inBand 5000000 10000000
theorem rule_f1305c0c50b3_32 (fen : Nat) :
    check_f1305c0c50b3_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f1305c0c50b3_32 4999999, check_f1305c0c50b3_32 5000000, check_f1305c0c50b3_32 10000000, check_f1305c0c50b3_32 10000001) =
    (false, true, true, false) := by decide

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文
第十七条　鉴定委托人或者利害关系人对鉴定结论有异议的，可以在收到房屋安全鉴定报告之日起十五日内，委托再次鉴定。
委托再次鉴定的，应当在房屋安全鉴定机构备案名录中选择原鉴定机构以外的其他鉴定机构。
对再次鉴定结论有异议的，房屋安全责任人或者利害关系人可以在三十日内向市房屋安全鉴定专家组申请复核。市房屋安全主管部门根据复核意见认定鉴定结论。
市房屋安全鉴定专家组由市住房保障和房屋管理主管部门负责建立。
日数余量 · 「十五日内」
-/
def check_f9676546c285_17 := remaining .day 15
theorem rule_f9676546c285_17 (used : Nat) :
    (∃ r : Int, check_f9676546c285_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f9676546c285_17 .day 14, check_f9676546c285_17 .day 15, check_f9676546c285_17 .day 16, check_f9676546c285_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文
第二十九条　违反本条例第九条规定的，由区房屋安全主管部门责令限期改正，处一万元以上五万元以下的罚款；情节严重的，处以五万元以上十万元以下的罚款。逾期不改正的，由区房屋安全主管部门依法申请人民法院强制执行。构成犯罪的，依法追究刑事责任。
违反本条例第九条第五项、第六项，涉及违法建设的，由城市管理、规划和自然资源部门按照有关规定予以查处。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f9676546c285_29 := inBand 1000000 5000000
theorem rule_f9676546c285_29 (fen : Nat) :
    check_f9676546c285_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f9676546c285_29 999999, check_f9676546c285_29 1000000, check_f9676546c285_29 5000000, check_f9676546c285_29 5000001) =
    (false, true, true, false) := by decide

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文
第三十一条　违反本条例第十五条规定的，由区房屋安全主管部门告知房屋安全责任人限期申请房屋安全鉴定，逾期仍不申请的，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_f9676546c285_31 := inBand 200000 1000000
theorem rule_f9676546c285_31 (fen : Nat) :
    check_f9676546c285_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_f9676546c285_31 199999, check_f9676546c285_31 200000, check_f9676546c285_31 1000000, check_f9676546c285_31 1000001) =
    (false, true, true, false) := by decide

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文
第五十条　在城市管理过程中，有下列行为之一的，由公安机关依法处理：
（一）围堵执法机构，围堵、伤害执法人员的；
（二）抢夺、损毁扣押物品的；
（三）拦截执法车辆，损毁行政执法设施、设备的；
（四）在行政执法机构办公场所滋事的；
（五）其他阻碍执法的行为。
任一情形 · 「在城市管理过程中，有下列行为之一的，由公安机关依法处理：」
-/
def check_0b4d06f02c98_50 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0b4d06f02c98_50 (x1 x2 x3 x4 x5 : Bool) :
    check_0b4d06f02c98_50 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0b4d06f02c98_50, and_assoc]
example : (check_0b4d06f02c98_50 false false false false false, check_0b4d06f02c98_50 false false false false true, check_0b4d06f02c98_50 true false false false false) =
    (false, true, true) := by decide

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文
第五十四条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_0b4d06f02c98_54 := reached 20200501
theorem rule_0b4d06f02c98_54 (d : Nat) (h : check_0b4d06f02c98_54 d) (later : Nat) (le : d ≤ later) :
    check_0b4d06f02c98_54 later := reached_later h le
example : ¬ check_0b4d06f02c98_54 20200430 ∧ check_0b4d06f02c98_54 20200501 := by
  unfold check_0b4d06f02c98_54 reached
  decide

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文
第二十八条　在城市绿地内禁止下列行为：
（一） 拦河截溪、取土采石、设置垃圾堆场、排放污水；
（二） 狩猎放牧、种植农作物、挖坑掘窖、堆放物料、沙石；
（三） 焚烧绿地、树木，营火、烧烤；
（四）
借树木作为支撑物或者固定物，张贴广告，晾晒衣物，缠绕绳索，架设电线、电缆或者照明设施；
（五）
围圈树木、攀折、刻划树木，擅自采摘花果，挖掘地被植物、剥损树皮、破坏植物根系；
（六） 损坏树木支架、护栏、建筑小品；
（七） 其他损害城市绿化及绿化设施的行为。
禁止行为 · 「在城市绿地内禁止下列行为：」
-/
def check_6bf7c35e6774_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_6bf7c35e6774_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_6bf7c35e6774_28 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_6bf7c35e6774_28, and_assoc]
example : (check_6bf7c35e6774_28 false false false false false false false, check_6bf7c35e6774_28 false false false false false false true, check_6bf7c35e6774_28 true false false false false false false) =
    (false, true, true) := by decide

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文
第四十条　违反本条例第二十八条第一项、第二项规定的，由市园林绿化主管部门责令赔偿损失，恢复原状，并由城市管理行政执法部门处一万元以上三万元以下的罚款。
违反本条例第二十八条第三项至第七项规定的，由市园林绿化主管部门责令赔偿损失，恢复原状，并由城市管理行政执法部门处以三千元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_6bf7c35e6774_40 := inBand 1000000 3000000
theorem rule_6bf7c35e6774_40 (fen : Nat) :
    check_6bf7c35e6774_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_6bf7c35e6774_40 999999, check_6bf7c35e6774_40 1000000, check_6bf7c35e6774_40 3000000, check_6bf7c35e6774_40 3000001) =
    (false, true, true, false) := by decide

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文
第四十一条　违反本条例第二十九条第二款规定，采摘古树名木果实、种子、枝叶的，由城市管理行政执法部门处以三千元以下的罚款；损伤古树名木的，由城市管理行政执法部门处以五千元以下的罚款；砍伐古树名木的，处以一万元以上三万元以下罚款,并依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_6bf7c35e6774_41 := inBand 1000000 3000000
theorem rule_6bf7c35e6774_41 (fen : Nat) :
    check_6bf7c35e6774_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_6bf7c35e6774_41 999999, check_6bf7c35e6774_41 1000000, check_6bf7c35e6774_41 3000000, check_6bf7c35e6774_41 3000001) =
    (false, true, true, false) := by decide

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文
第三十八条　妇女合法权益受到侵害的，可以向妇女联合会等妇女组织求助。妇女联合会等妇女组织应当维护被侵害妇女的合法权益，有权要求并协助有关部门或者单位查处。有关部门或者单位应当依法查处，并于三十日内予以答复；对遇有紧急情况需要救助的，应当依法实施救助，并在十日内予以答复。不予处理或者处理不当的，市、县（市）区人民政府负责妇女儿童工作的机构、妇女联合会可以向其提出督促处理意见，必要时可以提请同级人民政府开展督查。
日数余量 · 「三十日内」
-/
def check_9f45e7c83c59_38 := remaining .day 30
theorem rule_9f45e7c83c59_38 (used : Nat) :
    (∃ r : Int, check_9f45e7c83c59_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9f45e7c83c59_38 .day 29, check_9f45e7c83c59_38 .day 30, check_9f45e7c83c59_38 .day 31, check_9f45e7c83c59_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文
第四十四条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_9f45e7c83c59_44 := reached 20260101
theorem rule_9f45e7c83c59_44 (d : Nat) (h : check_9f45e7c83c59_44 d) (later : Nat) (le : d ≤ later) :
    check_9f45e7c83c59_44 later := reached_later h le
example : ¬ check_9f45e7c83c59_44 20251231 ∧ check_9f45e7c83c59_44 20260101 := by
  unfold check_9f45e7c83c59_44 reached
  decide

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文
第五十条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_d9106782bc39_50 := reached 20210701
theorem rule_d9106782bc39_50 (d : Nat) (h : check_d9106782bc39_50 d) (later : Nat) (le : d ≤ later) :
    check_d9106782bc39_50 later := reached_later h le
example : ¬ check_d9106782bc39_50 20210630 ∧ check_d9106782bc39_50 20210701 := by
  unfold check_d9106782bc39_50 reached
  decide

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文
第三十一条　承担安全评价、认证、检测、检验的机构应当具备国家规定的资质条件，并对其作出的安全评价、认证、检测、检验的结果负责，不得有下列行为：
（一）违反规定程序开展安全评价、认证、检测、检验等活动；
（二）涂改、倒卖、出租、出借资质证书；
（三）将承接的服务项目转让、转包给其他单位或者个人；
（四）出具虚假的报告、证明等材料；
（五）承担对同一建设项目的安全预评价和安全验收评价工作；
（六）对本机构设计的建设项目进行安全评价；
（七）法律、法规禁止的其他行为。
禁止行为 · 「承担安全评价、认证、检测、检验的机构应当具备国家规定的资质条件，并对其作出的安全评价、认证、检测、检验的结果负责，不得有下列行为：」
-/
def check_df78ac8642fc_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_df78ac8642fc_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_df78ac8642fc_31 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_df78ac8642fc_31, and_assoc]
example : (check_df78ac8642fc_31 false false false false false false false, check_df78ac8642fc_31 false false false false false false true, check_df78ac8642fc_31 true false false false false false false) =
    (false, true, true) := by decide

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文
第六十一条　违反本条例第十九条、第二十八条、第二十九条、第四十四条、第四十六条规定，生产经营单位有下列行为之一的，责令限期改正，可以处五万元以下的罚款;逾期未改正的，责令停产停业整顿，并处五万元以上十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下的罚款：
（一）未按照规定设置安全生产管理机构或者配备安全生产管理人员的;
（二）危险物品的生产、经营、储存单位以及矿山、金属冶炼、建筑施工、道路运输单位的主要负责人和安全生产管理人员未按照规定经考核合格的;
（三）未按照规定对从业人员、被派遣劳动者、实习学生进行安全生产教育和培训，或者未按照规定如实告知有关的安全生产事项的;
（四）特种作业人员未按照规定经专门的安全作业培训并取得相应资格，上岗作业的；
（五）未如实记录安全生产教育和培训情况的;
（六）未按照规定制定生产安全事故应急救援预案或者未定期组织演练的；
（七）未将事故隐患排查治理情况如实记录或者未向从业人员公示的。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_df78ac8642fc_61 := inBand 5000000 10000000
theorem rule_df78ac8642fc_61 (fen : Nat) :
    check_df78ac8642fc_61 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_df78ac8642fc_61 4999999, check_df78ac8642fc_61 5000000, check_df78ac8642fc_61 10000000, check_df78ac8642fc_61 10000001) =
    (false, true, true, false) := by decide

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文
第六十二条　违反本条例第二十六条规定，取得不带储存设施危险化学品经营许可证的单位将危险化学品储存在除供货单位和用户单位符合安全条件的专用仓库、专用场地或者专用储存室之外的场所的，责令限期改正，处五万元以上十万元以下的罚款；逾期未改正的，责令停产停业整顿直至由原发证机关吊销其相关许可证件；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_df78ac8642fc_62 := inBand 5000000 10000000
theorem rule_df78ac8642fc_62 (fen : Nat) :
    check_df78ac8642fc_62 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_df78ac8642fc_62 4999999, check_df78ac8642fc_62 5000000, check_df78ac8642fc_62 10000000, check_df78ac8642fc_62 10000001) =
    (false, true, true, false) := by decide

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文
第六十三条　违反本条例第三十一条规定，承担安全评价、认证、检测、检验的机构，有下列行为之一的，没收违法所得；违法所得在十万元以上的，并处违法所得二倍以上五倍以下的罚款；没有违法所得或者违法所得不足十万元的，单处或者并处十万元以上二十万元以下的罚款；对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款；给他人造成损害的，与生产经营单位承担连带赔偿责任；构成犯罪的，依法追究刑事责任：
（一）涂改、倒卖、出租、出借资质证书的；
（二）出具虚假的报告、证明等材料的。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_df78ac8642fc_63 := inBand 10000000 20000000
theorem rule_df78ac8642fc_63 (fen : Nat) :
    check_df78ac8642fc_63 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_df78ac8642fc_63 9999999, check_df78ac8642fc_63 10000000, check_df78ac8642fc_63 20000000, check_df78ac8642fc_63 20000001) =
    (false, true, true, false) := by decide

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文
第六十四条　违反本条例第三十九条规定，生产经营单位未建立健全事故隐患排查治理制度的，责令限期改正，可以处十万元以下的罚款;逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款;构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_df78ac8642fc_64 := inBand 10000000 20000000
theorem rule_df78ac8642fc_64 (fen : Nat) :
    check_df78ac8642fc_64 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_df78ac8642fc_64 9999999, check_df78ac8642fc_64 10000000, check_df78ac8642fc_64 20000000, check_df78ac8642fc_64 20000001) =
    (false, true, true, false) := by decide

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文
第六十五条　违反本条例第四十条、第四十三条规定，有下列行为之一的，责令限期改正；逾期未改正的，处二万元以上五万元以下罚款，责令生产经营单位停产停业整顿：
（一）生产经营单位的主要负责人未履行事故隐患排查治理职责的；
（二）生产经营单位未通过安全生产综合监督管理平台如实记录隐患排查治理情况的。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_df78ac8642fc_65 := inBand 2000000 5000000
theorem rule_df78ac8642fc_65 (fen : Nat) :
    check_df78ac8642fc_65 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_df78ac8642fc_65 1999999, check_df78ac8642fc_65 2000000, check_df78ac8642fc_65 5000000, check_df78ac8642fc_65 5000001) =
    (false, true, true, false) := by decide

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文
第六十六条　违反本条例规定，安全培训机构有下列情形之一的，责令限期改正，处一万元以下的罚款；逾期未改正的，责令停业整顿，处一万元以上三万元以下的罚款：
（一）不具备安全培训条件的；
（二）未按照统一的培训大纲组织教学培训的；
（三）未建立培训档案或者培训档案管理不规范的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_df78ac8642fc_66 := inBand 1000000 3000000
theorem rule_df78ac8642fc_66 (fen : Nat) :
    check_df78ac8642fc_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_df78ac8642fc_66 999999, check_df78ac8642fc_66 1000000, check_df78ac8642fc_66 3000000, check_df78ac8642fc_66 3000001) =
    (false, true, true, false) := by decide

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文
第六十七条　市、县（市）区人民政府及其有关部门、乡（镇）人民政府和街道办事处、开发区管理机构等人民政府派出机构有下列情形之一的，对相关责任人员依法给予处分：
（一）未能及时解决由于外部原因给生产经营单位造成事故隐患或者其他不安全因素的；
（二）未能有效组织救援致使生产安全事故损害扩大的；
（三）对生产安全事故隐瞒不报、谎报、漏报或者迟报的；
（四）对检查、验收不坚持标准，出具虚假材料的；
（五）阻挠、干涉生产安全事故调查处理或者责任追究的；
（六）其他玩忽职守、滥用职权、徇私舞弊行为。
任一情形 · 「市、县（市）区人民政府及其有关部门、乡（镇）人民政府和街道办事处、开发区管理机构等人民政府派出机构有下列情形之一的，对相关责任人员依法给予处分：」
-/
def check_df78ac8642fc_67 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_df78ac8642fc_67 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_df78ac8642fc_67 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_df78ac8642fc_67, and_assoc]
example : (check_df78ac8642fc_67 false false false false false false, check_df78ac8642fc_67 false false false false false true, check_df78ac8642fc_67 true false false false false false) =
    (false, true, true) := by decide

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文
第六十九条　本条例自2019年5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_df78ac8642fc_69 := reached 20190501
theorem rule_df78ac8642fc_69 (d : Nat) (h : check_df78ac8642fc_69 d) (later : Nat) (le : d ≤ later) :
    check_df78ac8642fc_69 later := reached_later h le
example : ¬ check_df78ac8642fc_69 20190430 ∧ check_df78ac8642fc_69 20190501 := by
  unfold check_df78ac8642fc_69 reached
  decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第十一条　交通运输主管部门应当自受理企业申请之日起二十日内，对符合本条例规定许可条件的，作出巡游出租汽车经营许可决定；对不符合规定条件的，作出不予行政许可决定。
日数余量 · 「自受理企业申请之日起二十日内」
-/
def check_b03e8c085231_11 := remaining .day 20
theorem rule_b03e8c085231_11 (used : Nat) :
    (∃ r : Int, check_b03e8c085231_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b03e8c085231_11 .day 19, check_b03e8c085231_11 .day 20, check_b03e8c085231_11 .day 21, check_b03e8c085231_11 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第十六条　交通运输主管部门应当自受理之日起二十日内作出许可或者不予许可的决定。二十日内不能作出决定的，经交通运输主管部门负责人批准，可以延长十日，并应当将延长期限的理由告知申请人。
交通运输主管部门对网络预约出租汽车经营申请作出行政许可决定的，应当向网约车平台公司发放明确经营范围及经营区域、经营期限为四年的网络预约出租汽车经营许可证。
对不符合规定条件的，作出不予行政许可决定。
日数余量 · 「自受理之日起二十日内」
-/
def check_b03e8c085231_16 := remaining .day 20
theorem rule_b03e8c085231_16 (used : Nat) :
    (∃ r : Int, check_b03e8c085231_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b03e8c085231_16 .day 19, check_b03e8c085231_16 .day 20, check_b03e8c085231_16 .day 21, check_b03e8c085231_16 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第二十条　申请网络预约出租汽车车辆运营许可的，应当有符合条件的车辆，并向所在地交通运输主管部门提出申请。经交通运输主管部门核实，符合规定条件的，为车辆核发网络预约出租汽车车辆运营许可证件。
有下列情形之一的，车辆应当退出网络预约出租汽车经营：
（一）车辆行驶里程达到六十万千米的；
（二）车辆行驶里程未达到六十万千米但使用年限达到八年的；
（三）车辆所有者的企业法人营业执照被吊销的，或者市场主体登记被撤销、注销的；
（四）个人车辆所有者的网络预约出租汽车驾驶员从业资格证被吊销、撤销或者注销的。
任一情形 · 「有下列情形之一的，车辆应当退出网络预约出租汽车经营：」
-/
def check_b03e8c085231_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b03e8c085231_20 (x1 x2 x3 x4 : Bool) :
    check_b03e8c085231_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b03e8c085231_20, and_assoc]
example : (check_b03e8c085231_20 false false false false, check_b03e8c085231_20 false false false true, check_b03e8c085231_20 true false false false) =
    (false, true, true) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第二十六条　巡游出租汽车车辆退出运营服务时，应当自退出之日起三日内改变车身颜色，拆除运营标志和专用设备，向交通运输主管部门交回相关运营证件。
未取得巡游出租汽车车辆运营许可证件的车辆不得安装、使用巡游出租汽车顶灯等巡游出租汽车标志。
日数余量 · 「自退出之日起三日内」
-/
def check_b03e8c085231_26 := remaining .day 3
theorem rule_b03e8c085231_26 (used : Nat) :
    (∃ r : Int, check_b03e8c085231_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_b03e8c085231_26 .day 2, check_b03e8c085231_26 .day 3, check_b03e8c085231_26 .day 4, check_b03e8c085231_26 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第二十八条　有下列情形之一的，交通运输主管部门应当收回巡游出租汽车车辆经营权：
（一）出现重大服务质量问题的；
（二）发生重大生产安全责任事故的；
（三）取得巡游出租汽车经营许可后无正当理由超过一百八十日不投入符合要求的车辆运营，或者运营后无正当理由连续一百八十日以上停运的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，交通运输主管部门应当收回巡游出租汽车车辆经营权：」
-/
def check_b03e8c085231_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b03e8c085231_28 (x1 x2 x3 x4 : Bool) :
    check_b03e8c085231_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b03e8c085231_28, and_assoc]
example : (check_b03e8c085231_28 false false false false, check_b03e8c085231_28 false false false true, check_b03e8c085231_28 true false false false) =
    (false, true, true) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第三十八条　乘客在乘坐出租汽车时，遇有下列情形之一的，可以拒绝支付费用：
（一）巡游出租汽车驾驶员不按照规定计价标准收费或者计程计价设备发生故障时继续运营的；
（二）因发生道路交通安全违法行为接受处理，不能将乘客及时送达目的地的；
（三）驾驶员在载客途中无正当理由终止服务的；
（四）驾驶员未经乘客同意招揽他人合乘的；
（五）巡游出租汽车驾驶员不按照规定向乘客出具相应票据的；
（六）线上提供服务的出租汽车车辆、驾驶员与线下实际提供服务的车辆、驾驶员不一致的；
（七）其他因驾驶员或者车辆原因，无法完成运营服务的情形。
任一情形 · 「乘客在乘坐出租汽车时，遇有下列情形之一的，可以拒绝支付费用：」
-/
def check_b03e8c085231_38 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b03e8c085231_38 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b03e8c085231_38 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b03e8c085231_38, and_assoc]
example : (check_b03e8c085231_38 false false false false false false false, check_b03e8c085231_38 false false false false false false true, check_b03e8c085231_38 true false false false false false false) =
    (false, true, true) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第五十一条　违反本条例规定，未取得相应许可，擅自从事出租汽车经营活动的，按照以下规定予以处罚：
（一）未取得巡游出租汽车经营许可从事巡游出租汽车经营活动的，由交通运输主管部门责令停止违法行为，并对经营者处以五千元以上一万元以下罚款；情节　严重的，处以一万元以上二万元以下罚款；
（二）未取得网络预约出租汽车经营许可从事网络预约出租汽车经营活动的，由交通运输主管部门责令改正，予以警告，并对网约车平台公司处以一万元以上三万元以下罚款；
（三）巡游出租汽车经营者使用未取得巡游出租汽车车辆运营许可证件的车辆从事巡游出租汽车经营活动的，由交通运输主管部门责令限期改正，并处以五千元以上一万元以下罚款；情节　严重的，可以吊销许可；
（四）使用未取得网络预约出租汽车车辆运营许可证件的车辆从事网络预约出租汽车经营活动的，由交通运输主管部门责令改正，予以警告，并对当事人处以三千元以上一万元以下罚款；
（五）未取得出租汽车驾驶员从业资格证从事出租汽车经营活动的，由交通运输主管部门责令改正，对驾驶员处以五百元以上一千元以下罚款；造成重大以上交通责任事故的，吊销许可。
使用伪造、变造的巡游出租汽车经营许可证件、网络预约出租汽车经营许可证件、巡游出租汽车车辆运营许可证件、网络预约出租汽车车辆运营许可证件、出租汽车驾驶员从业资格证从事出租汽车经营活动的，分别按照前款规定予以处罚。
出借巡游出租汽车经营许可证件、网络预约出租汽车经营许可证件、巡游出租汽车车辆运营许可证件、网络预约出租汽车车辆运营许可证件的，由交通运输主管部门责令停止违法行为，并对出借人处以二千元以上五千元以下罚款。
转借出租汽车驾驶员从业资格证的，由交通运输主管部门责令改正，并对行为人处二百元以上二千元以下罚款。
违反本条例规定，未取得巡游出租汽车车辆运营许可证件的车辆安装巡游出租汽车标志的，由交通运输主管部门予以没收。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_b03e8c085231_51 := inBand 1000000 2000000
theorem rule_b03e8c085231_51 (fen : Nat) :
    check_b03e8c085231_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_b03e8c085231_51 999999, check_b03e8c085231_51 1000000, check_b03e8c085231_51 2000000, check_b03e8c085231_51 2000001) =
    (false, true, true, false) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第五十二条　违反本条例规定，出租汽车经营者擅自改装车辆从事出租汽车运营的，车辆未参加定期检查或者定期检查不合格继续运营的，由交通运输主管部门责令限期改正，并处以五千元以上一万元以下罚款；情节严重的，可以吊销许可。
使用报废车辆从事出租汽车运营的，由交通运输主管部门暂扣车辆，移交公安机关处理，并对驾驶员处以一千元以上三千元以下罚款；情节严重的，可以吊销出租汽车驾驶员从业资格证。对出租汽车经营者处以一万元以上三万元以下罚款；情节严重的，可以吊销出租汽车车辆运营许可。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_b03e8c085231_52 := inBand 500000 1000000
theorem rule_b03e8c085231_52 (fen : Nat) :
    check_b03e8c085231_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_b03e8c085231_52 499999, check_b03e8c085231_52 500000, check_b03e8c085231_52 1000000, check_b03e8c085231_52 1000001) =
    (false, true, true, false) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第五十五条　违反本条例规定，巡游出租汽车经营企业未按照规定建立并落实投诉举报制度的，由交通运输主管部门责令改正，并处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_b03e8c085231_55 := inBand 500000 1000000
theorem rule_b03e8c085231_55 (fen : Nat) :
    check_b03e8c085231_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_b03e8c085231_55 499999, check_b03e8c085231_55 500000, check_b03e8c085231_55 1000000, check_b03e8c085231_55 1000001) =
    (false, true, true, false) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第五十六条　违反本条例规定，未按照规定安装、使用合格计程计价设备的，未使用符合税务部门规定发票的，由交通运输主管部门责令改正，对驾驶员处以二百元以上五百元以下罚款；对经营者处以一千元以上三千元以下罚款。
擅自拆卸、改动计程计价设备的，对相关责任人处以二千元以上五千元以下罚款；情节严重的，可以并处吊销许可。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b03e8c085231_56 := inBand 20000 50000
theorem rule_b03e8c085231_56 (fen : Nat) :
    check_b03e8c085231_56 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b03e8c085231_56 19999, check_b03e8c085231_56 20000, check_b03e8c085231_56 50000, check_b03e8c085231_56 50001) =
    (false, true, true, false) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第五十七条　违反本条例规定，巡游出租汽车经营企业、巡游出租汽车个体经营者未按照规定配置智能终端的，由交通运输主管部门责令改正，并处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_b03e8c085231_57 := inBand 500000 1000000
theorem rule_b03e8c085231_57 (fen : Nat) :
    check_b03e8c085231_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_b03e8c085231_57 499999, check_b03e8c085231_57 500000, check_b03e8c085231_57 1000000, check_b03e8c085231_57 1000001) =
    (false, true, true, false) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第五十八条　违反本条例规定，安排未取得出租汽车驾驶员从业资格证人员从事出租汽车运营的，由交通运输主管部门责令改正，对驾驶人员处以五百元以上一千元以下罚款，对经营者处以二千元以上五千元以下罚款；造成重大以上交通责任事故的，吊销许可。
无巡游出租汽车服务监督卡或者安排无服务监督卡人员从事巡游出租汽车运营的，按照前款规定处罚。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_b03e8c085231_58 := inBand 50000 100000
theorem rule_b03e8c085231_58 (fen : Nat) :
    check_b03e8c085231_58 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_b03e8c085231_58 49999, check_b03e8c085231_58 50000, check_b03e8c085231_58 100000, check_b03e8c085231_58 100001) =
    (false, true, true, false) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第五十九条　违反本条例规定，网约车平台公司有下列情形之一的，由交通运输主管部门责令改正，对每次违法行为处以五千元以上一万元以下罚款；情节严重的，处以一万元以上三万元以下罚款：
（一）为未取得网络预约出租汽车车辆运营许可证件的车辆或者未取得网络预约出租汽车驾驶员从业资格证的驾驶人员提供网络预约出租汽车运营服务信息对接的；
（二）线下实际提供服务的车辆、驾驶员与线上预约的车辆、驾驶员不一致的；
（三）未按照规定建立并落实投诉举报制度的；
（四）未按照规定提供共享信息，或者不配合交通运输主管部门调取查阅相关数据信息的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_b03e8c085231_59 := inBand 500000 1000000
theorem rule_b03e8c085231_59 (fen : Nat) :
    check_b03e8c085231_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_b03e8c085231_59 499999, check_b03e8c085231_59 500000, check_b03e8c085231_59 1000000, check_b03e8c085231_59 1000001) =
    (false, true, true, false) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第六十条　违反本条例规定，第三方聚合平台接入未取得经营许可的网约车平台公司的，由交通运输主管部门责令停止违法行为，并处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_b03e8c085231_60 := inBand 1000000 3000000
theorem rule_b03e8c085231_60 (fen : Nat) :
    check_b03e8c085231_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b03e8c085231_60 999999, check_b03e8c085231_60 1000000, check_b03e8c085231_60 3000000, check_b03e8c085231_60 3000001) =
    (false, true, true, false) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第六十一条　违反本条例规定，驾驶员有下列情形之一的，由交通运输主管部门责令改正，并处以二百元以上五百元以下罚款；情节严重的，处以五百元以上二千元以下罚款；情节特别严重的，可以吊销其出租汽车驾驶员从业资格证：
（一）拒载、甩客、绕道行驶的；
（二）未按照规定使用出租汽车车载设施设备的；
（三）违规揽客的；
（四）以欺骗、威胁等方式向乘客高额收取费用的；
（五）未经乘客允许搭载他人乘车的；
（六）其他损害乘客合法权益的行为。
出租汽车驾驶员利用出租汽车从事违法犯罪活动被依法处理的，交通运输主管部门可以吊销其出租汽车驾驶员从业资格证。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b03e8c085231_61 := inBand 20000 50000
theorem rule_b03e8c085231_61 (fen : Nat) :
    check_b03e8c085231_61 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b03e8c085231_61 19999, check_b03e8c085231_61 20000, check_b03e8c085231_61 50000, check_b03e8c085231_61 50001) =
    (false, true, true, false) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第六十二条　违反本条例规定，出租汽车异地运营、异地返程时滞留待租的，由交通运输主管部门对驾驶员处以二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_b03e8c085231_62 := inBand 200000 500000
theorem rule_b03e8c085231_62 (fen : Nat) :
    check_b03e8c085231_62 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_b03e8c085231_62 199999, check_b03e8c085231_62 200000, check_b03e8c085231_62 500000, check_b03e8c085231_62 500001) =
    (false, true, true, false) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第六十六条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_b03e8c085231_66 := reached 20240901
theorem rule_b03e8c085231_66 (d : Nat) (h : check_b03e8c085231_66 d) (later : Nat) (le : d ≤ later) :
    check_b03e8c085231_66 later := reached_later h le
example : ¬ check_b03e8c085231_66 20240831 ∧ check_b03e8c085231_66 20240901 := by
  unfold check_b03e8c085231_66 reached
  decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第十五条　责任区的具体范围和责任要求，由县（市）区市容和环境卫生主管部门书面告知责任人。
责任人应当按照规定的要求履行维护市容和环境卫生义务。
违反第二款规定的，予以警告、责令限期改正；逾期不改正的，处以二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_19bd959a2791_15 := inBand 20000 100000
theorem rule_19bd959a2791_15 (fen : Nat) :
    check_19bd959a2791_15 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_19bd959a2791_15 19999, check_19bd959a2791_15 20000, check_19bd959a2791_15 100000, check_19bd959a2791_15 100001) =
    (false, true, true, false) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第十七条　建筑物、构筑物的容貌应当符合下列规定：
（一）在临街的建筑物、构筑物上不得插挂、张贴、安装、晾晒有碍市容观瞻的任何物品；
（二）建筑物顶部、外走廊、平台、阳台、窗外等应当保持整洁，无堆放物料，无乱搭建；
（三）建筑物、构筑物应当保持整洁、完好、美观；主要街道两侧的建筑物、构筑物外立面应当按照有关规定及时粉刷、清洗、修饰和修复。
违反前款第一项、第二项规定的，责令改正，处以五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_19bd959a2791_17 := inBand 5000 20000
theorem rule_19bd959a2791_17 (fen : Nat) :
    check_19bd959a2791_17 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_19bd959a2791_17 4999, check_19bd959a2791_17 5000, check_19bd959a2791_17 20000, check_19bd959a2791_17 20001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
