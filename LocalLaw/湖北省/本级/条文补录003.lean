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

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文
第四十九条　违反本条例，不召回不安全畜禽产品的，由县级以上人民政府畜牧兽医行政主管部门、食品安全监督管理部门责令限期改正，没收违法所得和违法生产经营的畜禽产品，并可以没收用于违法生产经营的工具、设备、原料等物品，违法生产经营的畜禽产品货值金额不足1万元的，并处5万元以上10万元以下罚款；货值金额1万元以上的，并处货值金额十倍以上二十倍以下罚款；情节严重的，吊销许可证。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_84aaa05e14de_49 := inBand 5000000 10000000
theorem rule_84aaa05e14de_49 (fen : Nat) :
    check_84aaa05e14de_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_84aaa05e14de_49 4999999, check_84aaa05e14de_49 5000000, check_84aaa05e14de_49 10000000, check_84aaa05e14de_49 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文
第六十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_770b46c47394_60 := reached 20250101
theorem rule_770b46c47394_60 (d : Nat) (h : check_770b46c47394_60 d) (later : Nat) (le : d ≤ later) :
    check_770b46c47394_60 later := reached_later h le
example : ¬ check_770b46c47394_60 20241231 ∧ check_770b46c47394_60 20250101 := by
  unfold check_770b46c47394_60 reached
  decide

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文
第四十条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_a11a0060db5d_40 := reached 20260301
theorem rule_a11a0060db5d_40 (d : Nat) (h : check_a11a0060db5d_40 d) (later : Nat) (le : d ≤ later) :
    check_a11a0060db5d_40 later := reached_later h le
example : ¬ check_a11a0060db5d_40 20260228 ∧ check_a11a0060db5d_40 20260301 := by
  unfold check_a11a0060db5d_40 reached
  decide

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文
第二十条　采矿权人停办或者关闭矿山，按国务院有关规定办理审批手续后三十日内，到原发证机关办理采矿许可证注销手续。
日数余量 · 「三十日内」
-/
def check_5816917c217b_20 := remaining .day 30
theorem rule_5816917c217b_20 (used : Nat) :
    (∃ r : Int, check_5816917c217b_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5816917c217b_20 .day 29, check_5816917c217b_20 .day 30, check_5816917c217b_20 .day 31, check_5816917c217b_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文
第二十八条　违反本条例规定，有下列行为之一的，由县级以上地质矿产管理部门责令停止违法行为、没收违法所得、并处以一千元以上一万元以下的罚款或者吊销采矿许可证：
（一）擅自印制或者伪造、冒用采矿许可证的；
（二）收购、销售无采矿许可证的单位或者个人开采的矿产品的；
（三）不办理采矿许可证变更、注销登记手续的；
（四）不接受年检，拒绝监督检查或者弄虚作假的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上地质矿产管理部门责令停止违法行为、没收违法所得、并处以一千元以上一万元以下的罚款或者吊销采矿许可证：」
-/
def check_5816917c217b_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5816917c217b_28 (x1 x2 x3 x4 : Bool) :
    check_5816917c217b_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5816917c217b_28, and_assoc]
example : (check_5816917c217b_28 false false false false, check_5816917c217b_28 false false false true, check_5816917c217b_28 true false false false) =
    (false, true, true) := by decide

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文
第二十九条　国家机关可以根据履职需要建立严重失信名单，规范名单纳入程序和条
件，并向社会公布。
信用主体有下列行为之一的，应当纳入严重失信名单：
（一）严重损害公众身体健康和生命安全的行为；
（二）严重破坏市场公平竞争秩序和社会正常秩序的行为；
（三）有履行能力但拒不履行、逃避履行生效法律文书确定的义务的行为；
（四）拒不履行国防义务，危害国防利益的行为；
（五）国家规定的其他严重失信行为。
任一情形 · 「信用主体有下列行为之一的，应当纳入严重失信名单：」
-/
def check_6b9207781be9_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6b9207781be9_29 (x1 x2 x3 x4 x5 : Bool) :
    check_6b9207781be9_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6b9207781be9_29, and_assoc]
example : (check_6b9207781be9_29 false false false false false, check_6b9207781be9_29 false false false false true, check_6b9207781be9_29 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文
第三十五条　信用信息提供单位发现其向省信用信息中心提供的信息存在错误、遗漏的，应当及时更正，并将更正后的信息及时报送省信用信息中心。
信用主体认为省信用信息中心记载的社会信用信息存在错误、遗漏或者侵犯其商业秘密、个人隐私等合法权益的，有权向省信用信息中心提出书面异议申请，并说明理由。
省信用信息中心收到异议申请后，对属于自身原因造成的，应当自收到异议申请三日内依法作出处理。对属于信用信息提供单位更正范围的，应当自收到异议申请二日内转交信用信息提供单位办理；信用信息提供单位应当在七日内依法作出处理，并将结果报送省信用信息中心，省信用信息中心在二日内将处理结果告知异议申请人。
信用信息提供单位未在规定期限内报送处理结果的，省信用信息中心应当中止披露、查询该信息。
省信用信息中心在异议申请处理期间，应当对异议信息进行标注。
日数余量 · 「七日内」
-/
def check_6b9207781be9_35 := remaining .day 7
theorem rule_6b9207781be9_35 (used : Nat) :
    (∃ r : Int, check_6b9207781be9_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_6b9207781be9_35 .day 6, check_6b9207781be9_35 .day 7, check_6b9207781be9_35 .day 8, check_6b9207781be9_35 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文
第三十六条　信用主体依法纠正失信行为、消除不利影响，可以向信用信息提供单位提出信用修复的申请。
经审查符合信用修复条
件的，信用信息提供单位应当在三日内作出信用修复决定并报送省信用信息中心。省信用信息中心收到信用修复决定后，应当及时删除原始失信信用信息并将修复记录归档管理。国家另有规定的除外。
信用主体的信用修复后，按照规定不再作为联合惩戒对象。
日数余量 · 「三日内」
-/
def check_6b9207781be9_36 := remaining .day 3
theorem rule_6b9207781be9_36 (used : Nat) :
    (∃ r : Int, check_6b9207781be9_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_6b9207781be9_36 .day 2, check_6b9207781be9_36 .day 3, check_6b9207781be9_36 .day 4, check_6b9207781be9_36 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文
第四十四条　本条例自2017年7月1日起施行。
施行日 · 「本条例自2017年7月1日起施行。」
-/
def check_6b9207781be9_44 := reached 20170701
theorem rule_6b9207781be9_44 (d : Nat) (h : check_6b9207781be9_44 d) (later : Nat) (le : d ≤ later) :
    check_6b9207781be9_44 later := reached_later h le
example : ¬ check_6b9207781be9_44 20170630 ∧ check_6b9207781be9_44 20170701 := by
  unfold check_6b9207781be9_44 reached
  decide

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文
第五十三条　违反本条例规定，种子生产经营者未依法取得种子生产经营许可证通过网络销售种子的，由县级以上人民政府农业农村、林业主管部门责令限期改正，没收违法所得和种子；违法生产经营的货值金额不足1万元的，并处3千元以上3万元以下罚款；货值金额1万元以上的，并处货值金额三倍以上五倍以下罚款。
违反本条例规定，电子商务平台经营者未按照规定履行核验、登记义务的，由县级以上人民政府负责电子商务工作的主管部门责令限期改正；逾期不改正的，处2万元以上10万元以下罚款；情节严重的，责令停业整顿，并处10万元以上50万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_359a14a5b043_53 := inBand 2000000 10000000
theorem rule_359a14a5b043_53 (fen : Nat) :
    check_359a14a5b043_53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_359a14a5b043_53 1999999, check_359a14a5b043_53 2000000, check_359a14a5b043_53 10000000, check_359a14a5b043_53 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文
第六十条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_b5e8166d7f08_60 := reached 20240701
theorem rule_b5e8166d7f08_60 (d : Nat) (h : check_b5e8166d7f08_60 d) (later : Nat) (le : d ≤ later) :
    check_b5e8166d7f08_60 later := reached_later h le
example : ¬ check_b5e8166d7f08_60 20240630 ∧ check_b5e8166d7f08_60 20240701 := by
  unfold check_b5e8166d7f08_60 reached
  decide

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文
第三十八条　违反本条例第十六条第一款规定，施工图设计文件审查机构对未经审查或者经审查不符合绿色建筑等级要求的施工图设计文件出具审查合格书的，由县级以上人民政府住房和城乡建设主管部门责令改正，处1万元以上3万元以下罚款；情节严重的，不再将其列入审查机构名录。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_eae75f59858a_38 := inBand 1000000 3000000
theorem rule_eae75f59858a_38 (fen : Nat) :
    check_eae75f59858a_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_eae75f59858a_38 999999, check_eae75f59858a_38 1000000, check_eae75f59858a_38 3000000, check_eae75f59858a_38 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文
第三十九条　违反本条例第十九条规定，工程质量检测机构出具虚假检测数据或者检测报告的，由县级以上人民政府住房和城乡建设主管部门责令改正，处5万元以上10万元以下罚款；造成危害后果的，处10万元以上20万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_eae75f59858a_39 := inBand 5000000 10000000
theorem rule_eae75f59858a_39 (fen : Nat) :
    check_eae75f59858a_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_eae75f59858a_39 4999999, check_eae75f59858a_39 5000000, check_eae75f59858a_39 10000000, check_eae75f59858a_39 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文
第四十三条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_eae75f59858a_43 := reached 20240301
theorem rule_eae75f59858a_43 (d : Nat) (h : check_eae75f59858a_43 d) (later : Nat) (le : d ≤ later) :
    check_eae75f59858a_43 later := reached_later h le
example : ¬ check_eae75f59858a_43 20240229 ∧ check_eae75f59858a_43 20240301 := by
  unfold check_eae75f59858a_43 reached
  decide

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文
第二十五条　任何单位和个人不得以老年教育的名义从事违法活动。
禁止在老年教育活动中从事下列行为：
（一）进行虚假宣传诱导消费、骗取财物；
（二）实施传销、变相传销或者非法集资等行为；
（三）以养生、保健、投资、收藏等名义开展营利性活动；
（四）无正当理由终止办学、抽逃资金或者挪用办学经费；
（五）其他侵犯老年人合法权益的行为。
禁止行为 · 「禁止在老年教育活动中从事下列行为：」
-/
def check_f8543bf344ec_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f8543bf344ec_25 (x1 x2 x3 x4 x5 : Bool) :
    check_f8543bf344ec_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f8543bf344ec_25, and_assoc]
example : (check_f8543bf344ec_25 false false false false false, check_f8543bf344ec_25 false false false false true, check_f8543bf344ec_25 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文
第四十条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_f8543bf344ec_40 := reached 20260301
theorem rule_f8543bf344ec_40 (d : Nat) (h : check_f8543bf344ec_40 d) (later : Nat) (le : d ≤ later) :
    check_f8543bf344ec_40 later := reached_later h le
example : ¬ check_f8543bf344ec_40 20260228 ∧ check_f8543bf344ec_40 20260301 := by
  unfold check_f8543bf344ec_40 reached
  decide

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文
第三十三条　建设单位未按照本条例第十二条第二款规定，剥离耕作层土壤的，由县级以上人民政府农业农村主管部门责令限期改正；施工单位违反本条例第十三条第二款规定，损坏耕作层土壤的，由县级以上人民政府自然资源主管部门责令限期改正。逾期不改正或者无法改正的，按照耕作层土壤的损坏面积处以每平方米30元以上50元以下罚款。
罚款区间 · 「30元以上50元以下罚款」
-/
def check_bfd734c6c040_33 := inBand 3000 5000
theorem rule_bfd734c6c040_33 (fen : Nat) :
    check_bfd734c6c040_33 fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 2000 :=
  offset_iff 3000 5000 fen (by decide)
example : (check_bfd734c6c040_33 2999, check_bfd734c6c040_33 3000, check_bfd734c6c040_33 5000, check_bfd734c6c040_33 5001) =
    (false, true, true, false) := by decide

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文
第三十四条　违反本条例第十五条第一款规定，损毁或者非法占用田间基础设施的，由县级以上人民政府农业农村主管部门责令停止违法行为，限期恢复原状或者修复；逾期未恢复原状或者修复的，依法赔偿损失，并由县级以上人民政府农业农村主管部门处以2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_bfd734c6c040_34 := inBand 200000 1000000
theorem rule_bfd734c6c040_34 (fen : Nat) :
    check_bfd734c6c040_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_bfd734c6c040_34 199999, check_bfd734c6c040_34 200000, check_bfd734c6c040_34 1000000, check_bfd734c6c040_34 1000001) =
    (false, true, true, false) := by decide

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文
第三十五条　违反本条例第十八条第一款规定，生产、销售未依法登记的肥料、土壤调理剂的，由县级以上人民政府农业农村主管部门责令停止违法行为，没收违法产品，并处违法所得1倍以上3倍以下罚款；没有违法所得的，处以5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_bfd734c6c040_35 := inBand 500000 2000000
theorem rule_bfd734c6c040_35 (fen : Nat) :
    check_bfd734c6c040_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_bfd734c6c040_35 499999, check_bfd734c6c040_35 500000, check_bfd734c6c040_35 2000000, check_bfd734c6c040_35 2000001) =
    (false, true, true, false) := by decide

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文
第四十五条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_ebb28f10c8a3_45 := reached 20250701
theorem rule_ebb28f10c8a3_45 (d : Nat) (h : check_ebb28f10c8a3_45 d) (later : Nat) (le : d ≤ later) :
    check_ebb28f10c8a3_45 later := reached_later h le
example : ¬ check_ebb28f10c8a3_45 20250630 ∧ check_ebb28f10c8a3_45 20250701 := by
  unfold check_ebb28f10c8a3_45 reached
  decide

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文
第十五条　药品生产企业（车间）在《药品生产许可证》有效期限内连续停产六个月以上的，在恢复生产药品后3日内，应当报当地药品监督管理部门备案，并接受药品监督管理部门的监督检查、抽样检验。
日数余量 · 「3日内」
-/
def check_85d358200c7f_15 := remaining .day 3
theorem rule_85d358200c7f_15 (used : Nat) :
    (∃ r : Int, check_85d358200c7f_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_85d358200c7f_15 .day 2, check_85d358200c7f_15 .day 3, check_85d358200c7f_15 .day 4, check_85d358200c7f_15 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文
第十九条　药品经营企业在《药品经营许可证》有效期限内连续停业六个月以上的，在恢复经营药品后3日内，应当报当地药品监督管理部门备案，并接受药品监督管理部门的监督检查。
日数余量 · 「3日内」
-/
def check_85d358200c7f_19 := remaining .day 3
theorem rule_85d358200c7f_19 (used : Nat) :
    (∃ r : Int, check_85d358200c7f_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_85d358200c7f_19 .day 2, check_85d358200c7f_19 .day 3, check_85d358200c7f_19 .day 4, check_85d358200c7f_19 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文
第四十六条　违反本条例第十五条、第十九条、第三十八条第二款不按照规定备案或者报告的，由县级以上药品监督管理部门给予警告，责令限期改正；逾期不改正的，处5000元以上2万元以下的罚款。
违反本条例第四十条第二款规定的，按照前款规定处罚。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_85d358200c7f_46 := inBand 500000 2000000
theorem rule_85d358200c7f_46 (fen : Nat) :
    check_85d358200c7f_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_85d358200c7f_46 499999, check_85d358200c7f_46 500000, check_85d358200c7f_46 2000000, check_85d358200c7f_46 2000001) =
    (false, true, true, false) := by decide

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文
第四十七条　违反本条例第十七条第二款、第十八条第二款、第二十一条第一款和第三款、第二十四条规定的，由县级以上药品监督管理部门没收违法药品和违法所得，并处违法药品货值金额二倍以上五倍以下的罚款；违法药品货值金额不足5000元的，处5000元以上2万元以下的罚款。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_85d358200c7f_47 := inBand 500000 2000000
theorem rule_85d358200c7f_47 (fen : Nat) :
    check_85d358200c7f_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_85d358200c7f_47 499999, check_85d358200c7f_47 500000, check_85d358200c7f_47 2000000, check_85d358200c7f_47 2000001) =
    (false, true, true, false) := by decide

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文
第四十九条　药品使用单位未按照药品使用质量管理规范使用药品的，由县级以上药品监督管理部门给予警告，责令限期改正；逾期不改正的，处2000元以上2万元以下的罚款；情节严重的，由有关部门依法吊销执业许可证。
罚款区间 · 「2000元以上2万元以下的罚款」
-/
def check_85d358200c7f_49 := inBand 200000 2000000
theorem rule_85d358200c7f_49 (fen : Nat) :
    check_85d358200c7f_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_85d358200c7f_49 199999, check_85d358200c7f_49 200000, check_85d358200c7f_49 2000000, check_85d358200c7f_49 2000001) =
    (false, true, true, false) := by decide

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文
第五十条　违反本条例第三十二条第二款规定的，由市场监督管理部门对负有责任的广告主、广告经营者、广告发布者给予警告，责令改正；拒不改正的，处2万元以上5万元以下的罚款；情节严重的，由卫生健康主管部门依法吊销《医疗机构执业许可证》。
罚款区间 · 「2万元以上5万元以下的罚款」
-/
def check_85d358200c7f_50 := inBand 2000000 5000000
theorem rule_85d358200c7f_50 (fen : Nat) :
    check_85d358200c7f_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_85d358200c7f_50 1999999, check_85d358200c7f_50 2000000, check_85d358200c7f_50 5000000, check_85d358200c7f_50 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文
第五十一条　违反本条例第三十九条规定的，由县级以上药品监督管理部门给予警告，责令改正，没收违法生产、销售的产品和违法所得，并处违法生产、销售的产品货值金额二倍以上五倍以下的罚款；违法生产、销售的产品货值金额不足5000元的，处5000元以上2万元以下的罚款；情节严重的，责令停产停业。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_85d358200c7f_51 := inBand 500000 2000000
theorem rule_85d358200c7f_51 (fen : Nat) :
    check_85d358200c7f_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_85d358200c7f_51 499999, check_85d358200c7f_51 500000, check_85d358200c7f_51 2000000, check_85d358200c7f_51 2000001) =
    (false, true, true, false) := by decide

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文
第五十四条　药品监督管理部门和其他有关部门及其工作人员有下列行为之一的，由主管部门或者监察机关责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分，造成严重后果的，其主要负责人应当引咎辞职：
（一）违法办理行政许可或者违法进行抽查检验的；
（二）不履行或者未严格履行监督检查职责，造成药品安全事故的；
（三）利用职权推荐药品或者在药品招标采购中牟取私利的；
（四）参与药品经营活动的；
（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「药品监督管理部门和其他有关部门及其工作人员有下列行为之一的，由主管部门或者监察机关责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分，造成严重后果的，其主要负责人应当引咎辞职：」
-/
def check_85d358200c7f_54 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_85d358200c7f_54 (x1 x2 x3 x4 x5 : Bool) :
    check_85d358200c7f_54 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_85d358200c7f_54, and_assoc]
example : (check_85d358200c7f_54 false false false false false, check_85d358200c7f_54 false false false false true, check_85d358200c7f_54 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文
第二十八条　从有钉螺地带向非疫区供土、供水时不落实防止钉螺扩散措施的，由县级人民政府有关主管部门依据各自职责责令违法单位或者个人停止违法行为并予以整改，对单位处2000元以上2万元以下的罚款，对个人处500元以上2000元以下罚款；逾期不整改的，由有关主管部门采取相关措施防止钉螺扩散，所需费用由违法单位或者个人承担。
罚款区间 · 「2000元以上2万元以下的罚款」
-/
def check_3a961b5359b9_28 := inBand 200000 2000000
theorem rule_3a961b5359b9_28 (fen : Nat) :
    check_3a961b5359b9_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3a961b5359b9_28 199999, check_3a961b5359b9_28 200000, check_3a961b5359b9_28 2000000, check_3a961b5359b9_28 2000001) =
    (false, true, true, false) := by decide

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文
第二十七条　行政执法机关依法受理请求保护人身权、财产权或者其他权益的申请后，应当及时采取保护措施。
对不采取保护措施的，除必须即时答复的以外，行政执法机关应当在15日内书面答复申请人并告之理由和相关权利。法律、法规另有规定的，从其规定。
日数余量 · 「15日内」
-/
def check_5c25e84629db_27 := remaining .day 15
theorem rule_5c25e84629db_27 (used : Nat) :
    (∃ r : Int, check_5c25e84629db_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5c25e84629db_27 .day 14, check_5c25e84629db_27 .day 15, check_5c25e84629db_27 .day 16, check_5c25e84629db_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文
第八条　制造、修理计量器具不得有下列行为：
（一）制造、改装国家明令禁止使用的计量器具；
（二）使用残次零部件组装或者修理计量器具；
（三）出厂未经检定或者经检定不合格的计量器具。
禁止行为 · 「制造、修理计量器具不得有下列行为：」
-/
def check_419863ec2cee_8 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_419863ec2cee_8 (x1 x2 x3 : Bool) :
    check_419863ec2cee_8 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_419863ec2cee_8, and_assoc]
example : (check_419863ec2cee_8 false false false, check_419863ec2cee_8 false false true, check_419863ec2cee_8 true false false) =
    (false, true, true) := by decide

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文
第十一条　生产、经营中使用计量器具不得有下列行为：
（一）利用计量器具作弊；
（二）使用未经检定、经检定不合格或者超过检定有效期的计量器具；
（三）使用准确度不符合国家有关规定的计量器具；
（四）使用未经考核合格或者超过有效期的计量标准；
（五）违反国家有关规定，使用非法定计量单位的计量器具。
禁止行为 · 「生产、经营中使用计量器具不得有下列行为：」
-/
def check_419863ec2cee_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_419863ec2cee_11 (x1 x2 x3 x4 x5 : Bool) :
    check_419863ec2cee_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_419863ec2cee_11, and_assoc]
example : (check_419863ec2cee_11 false false false false false, check_419863ec2cee_11 false false false false true, check_419863ec2cee_11 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501912f73dde75b04
原文
第四十九条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_6d187b069b10_49 := reached 20241101
theorem rule_6d187b069b10_49 (d : Nat) (h : check_6d187b069b10_49 d) (later : Nat) (le : d ≤ later) :
    check_6d187b069b10_49 later := reached_later h le
example : ¬ check_6d187b069b10_49 20241031 ∧ check_6d187b069b10_49 20241101 := by
  unfold check_6d187b069b10_49 reached
  decide

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文
第十四条　从事出租汽车客运经营的，应当向所在地县级运管机构提出申请，其所在地在市辖区的，应当向市级运管机构提出申请，并提交符合本条例规定条件的相关材料。运管机构应当自受理申请之日起15日内审查完毕，作出许可或者不予许可的决定。准予许可的，运管机构应当向申请人颁发道路运输经营许可证，并按核定的车辆数量配发道路运输证和经营权证明；不予许可的，应当书面通知申请人并说明理由。
出租汽车客运经营的具体管理办法由省人民政府制定。
日数余量 · 「自受理申请之日起15日内」
-/
def check_6c94a8a8a5c2_14 := remaining .day 15
theorem rule_6c94a8a8a5c2_14 (used : Nat) :
    (∃ r : Int, check_6c94a8a8a5c2_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6c94a8a8a5c2_14 .day 14, check_6c94a8a8a5c2_14 .day 15, check_6c94a8a8a5c2_14 .day 16, check_6c94a8a8a5c2_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文
第二十八条　申请从事汽车租赁经营的，应当具备下列条件：
（一）有不少于10辆经检测合格的车辆；
（二）停车场面积不少于正常保有租赁汽车垂直投影面积的1.5倍；
（三）有健全的安全生产管理制度；
（四）有相应的专业人员和管理人员。
全部条件 · 「申请从事汽车租赁经营的，应当具备下列条件：」
-/
def check_6c94a8a8a5c2_28 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_6c94a8a8a5c2_28 (x1 x2 x3 x4 : Bool) :
    check_6c94a8a8a5c2_28 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_6c94a8a8a5c2_28, and_assoc]
example : (check_6c94a8a8a5c2_28 true true true true, check_6c94a8a8a5c2_28 true true true false, check_6c94a8a8a5c2_28 false true true true) =
    (true, false, false) := by decide

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文
第三十三条　县级以上人民政府交通主管部门应当加强对运管机构实施道路运输管理工作的指导监督；上级运管机构应当对下级运管机构的执法活动进行监督检查，及时纠正其违法或者不当的行政行为。
运管机构应当公开受理举报、投诉的电话、通信地址、电子邮件信箱；对受理的投诉，应当在30日内予以答复。
日数余量 · 「30日内」
-/
def check_6c94a8a8a5c2_33 := remaining .day 30
theorem rule_6c94a8a8a5c2_33 (used : Nat) :
    (∃ r : Int, check_6c94a8a8a5c2_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6c94a8a8a5c2_33 .day 29, check_6c94a8a8a5c2_33 .day 30, check_6c94a8a8a5c2_33 .day 31, check_6c94a8a8a5c2_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文
第三十八条　未取得道路运输经营许可擅自从事出租汽车客运经营的，县级以上运管机构可以暂扣车辆，并妥善保管，不得使用，不得收取或者变相收取保管费用。除因不可抗力外，造成车辆及随车物品遗失、损坏的，应当依法赔偿。当事人应当在15日内到运管机构接受处理，违法行为改正后，运管机构应当立即放行。
道路运输经营车辆未按照规定进行机动车综合性能检测，或者其驾驶人员不符合规定条件的，县级以上运管机构可以责令停止车辆运行，限期予以改正。
日数余量 · 「15日内」
-/
def check_6c94a8a8a5c2_38 := remaining .day 15
theorem rule_6c94a8a8a5c2_38 (used : Nat) :
    (∃ r : Int, check_6c94a8a8a5c2_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6c94a8a8a5c2_38 .day 14, check_6c94a8a8a5c2_38 .day 15, check_6c94a8a8a5c2_38 .day 16, check_6c94a8a8a5c2_38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文
第四十二条　有下列情形之一的，由县级以上运管机构责令改正，可以处1000元以上5000元以下的罚款；情节严重的，可以暂扣相关道路运输经营许可证件：
（一）使用无道路运输证的车辆从事经营的；
（二）站场经营者不按规定代理发售客票或者不按规定结清所代售的票款的；
（三）驾驶员培训经营者使用不符合规定的车辆、场地，未按照规定的培训学时开展培训业务，或者不按照规定填制和发放培训记录的。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_6c94a8a8a5c2_42 := inBand 100000 500000
theorem rule_6c94a8a8a5c2_42 (fen : Nat) :
    check_6c94a8a8a5c2_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6c94a8a8a5c2_42 99999, check_6c94a8a8a5c2_42 100000, check_6c94a8a8a5c2_42 500000, check_6c94a8a8a5c2_42 500001) =
    (false, true, true, false) := by decide

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文
第四十三条　机动车综合性能检测、汽车租赁经营者有下列情形之一的，由县级以上运管机构责令改正；有违法所得的，没收违法所得；没有违法所得的或者违法所得不足3000元的，处5000元以上1万元以下的罚款；违法所得超过3000元的，处违法所得二倍以上五倍以下的罚款；情节严重的，责令停产停业：
（一）未按国家有关技术标准和规范进行机动车综合性能检测或者出具虚假检测报告的；
（二）汽车租赁经营者使用非租赁经营者所属的车辆或者未办理合法租赁经营手续的车辆用于租赁的。
罚款区间 · 「5000元以上1万元以下的罚款」
-/
def check_6c94a8a8a5c2_43 := inBand 500000 1000000
theorem rule_6c94a8a8a5c2_43 (fen : Nat) :
    check_6c94a8a8a5c2_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_6c94a8a8a5c2_43 499999, check_6c94a8a8a5c2_43 500000, check_6c94a8a8a5c2_43 1000000, check_6c94a8a8a5c2_43 1000001) =
    (false, true, true, false) := by decide

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文
第四十五条　经营者违反本条例第三十一条第二款、第三十二条第二款规定的，由县级以上运管机构责令改正，处警告或者50元以上500元以下的罚款；情节严重的，处500元以上3000元以下的罚款。
罚款区间 · 「50元以上500元以下的罚款」
-/
def check_6c94a8a8a5c2_45 := inBand 5000 50000
theorem rule_6c94a8a8a5c2_45 (fen : Nat) :
    check_6c94a8a8a5c2_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_6c94a8a8a5c2_45 4999, check_6c94a8a8a5c2_45 5000, check_6c94a8a8a5c2_45 50000, check_6c94a8a8a5c2_45 50001) =
    (false, true, true, false) := by decide

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文
第十六条　邮政企业对用户交寄的邮件，应当按照规定的服务标准，及时、准确、安全投递。
本省同一城市市区内互寄的信件，应当在2日内完成投递；本省市州人民政府所在地城市间互寄的信件，应当在3日内完成投递；本省同一市州的市县间互寄的信件，应当在5日内完成投递；本省不同市州的市县间互寄的信件，应当在7日内完成投递。
城市邮件的投递频次应当每天不少于1次；乡、镇人民政府所在地邮件的投递频次应当每周不少于5次；村民委员会所在地邮件的投递频次应当每周不少于3次。
交通不便的边远地区邮件，按照邮政管理部门规定的时限、频次投递。
日数余量 · 「2日内」
-/
def check_2c9507505cfe_16 := remaining .day 2
theorem rule_2c9507505cfe_16 (used : Nat) :
    (∃ r : Int, check_2c9507505cfe_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_2c9507505cfe_16 .day 1, check_2c9507505cfe_16 .day 2, check_2c9507505cfe_16 .day 3, check_2c9507505cfe_16 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文
第五十二条　邮政企业、快递企业违反本条例第二十二条、第二十七条规定，有下列行为之一的，由邮政管理部门责令改正，处2千元以上1万元以下罚款；情节严重的，处1万元以上3万元以下罚款：
（一）无故积压邮件、快件和汇款；
（二）强迫、误导或者限定用户使用指定的业务，向用户搭售商品、服务或者附加其他不合理条件；
（三）野蛮分拣，以抛扔、踩踏或者其他危险方法处理邮件、快件；
（四）服务不符合国家标准，损害用户利益。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_2c9507505cfe_52 := inBand 1000000 3000000
theorem rule_2c9507505cfe_52 (fen : Nat) :
    check_2c9507505cfe_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_2c9507505cfe_52 999999, check_2c9507505cfe_52 1000000, check_2c9507505cfe_52 3000000, check_2c9507505cfe_52 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文
第五十三条　邮政企业、快递企业违反本条例第三十七条第二款规定，未按照标准保管快递运单、电子档案和保管期满后未按照规定集中销毁或者删除的，由邮政管理部门责令改正，处3千元以上1万元以下罚款；情节严重的，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_2c9507505cfe_53 := inBand 1000000 5000000
theorem rule_2c9507505cfe_53 (fen : Nat) :
    check_2c9507505cfe_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2c9507505cfe_53 999999, check_2c9507505cfe_53 1000000, check_2c9507505cfe_53 5000000, check_2c9507505cfe_53 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文
第五十七条　邮政管理部门工作人员在监督管理工作中有下列行为之一，尚不构成犯罪的，由所在单位或者有关部门给予处分：
（一）泄露监督检查中知悉的商业秘密的；
（二）滥用职权、玩忽职守、徇私舞弊的；
（三）违反法定程序实施监督检查的；
（四）其他不依法履行监督管理职责的。
任一情形 · 「邮政管理部门工作人员在监督管理工作中有下列行为之一，尚不构成犯罪的，由所在单位或者有关部门给予处分：」
-/
def check_2c9507505cfe_57 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2c9507505cfe_57 (x1 x2 x3 x4 : Bool) :
    check_2c9507505cfe_57 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2c9507505cfe_57, and_assoc]
example : (check_2c9507505cfe_57 false false false false, check_2c9507505cfe_57 false false false true, check_2c9507505cfe_57 true false false false) =
    (false, true, true) := by decide

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文
第十条　开展铁路选线设计时，县级以上人民政府及其有关部门应当落实省域战略规划要求，衔接有关专项规划和市（州）、县（市）战略规划，结合军民融合需要，充分考虑安全、便捷等因素，广泛征求意见，提出完善建议。铁路车站项目的规划、设计、建设，应当与公路、水路、民航、城市交通等交通方式相衔接，依法落实母婴保健、无障碍环境建设、适老化改造等规定，为老、幼、病、残、孕旅客以及其他旅客安全便捷出行创造条件。铁路选线确定后，应当在三十日内向社会公布。
日数余量 · 「三十日内」
-/
def check_de1fa597a792_10 := remaining .day 30
theorem rule_de1fa597a792_10 (used : Nat) :
    (∃ r : Int, check_de1fa597a792_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_de1fa597a792_10 .day 29, check_de1fa597a792_10 .day 30, check_de1fa597a792_10 .day 31, check_de1fa597a792_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文
第十九条　在铁路线路安全保护区内，禁止实施下列行为：（一）放养牲畜、拓荒；（二）排污，倾倒垃圾或者其他危害铁路安全的物质；（三）烧荒或者焚烧草木、垃圾、祭品等容易产生烟雾、粉尘、火焰的物质；（四）燃放烟花爆竹；（五）攀爬、钻越铁路线路防护设施；（六）法律、法规禁止的其他行为。
禁止行为 · 「在铁路线路安全保护区内，禁止实施下列行为：」
-/
def check_de1fa597a792_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_de1fa597a792_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_de1fa597a792_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_de1fa597a792_19, and_assoc]
example : (check_de1fa597a792_19 false false false false false false, check_de1fa597a792_19 false false false false false true, check_de1fa597a792_19 true false false false false false) =
    (false, true, true) := by decide

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文
第五十四条　违反本条例第四十一条规定，实施破坏铁路管理秩序、危害铁路安全行为的，由公安机关责令改正，对单位处1万元以上5万元以下罚款，对个人处500元以上2千元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_de1fa597a792_54 := inBand 1000000 5000000
theorem rule_de1fa597a792_54 (fen : Nat) :
    check_de1fa597a792_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_de1fa597a792_54 999999, check_de1fa597a792_54 1000000, check_de1fa597a792_54 5000000, check_de1fa597a792_54 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文
第五十四条　违反本条例第十八条第二款规定，向水体排放船舶水污染物的，由船舶污染防治主管部门责令停止违法行为，处1万元以上10万元以下罚款；造成水污染的，责令限期采取治理措施消除污染，处2万元以上20万元以下罚款；逾期不采取治理措施的，指定有治理能力的单位代为治理，所需费用由船舶承担。违反本条例第十八条第三款规定，内河船舶通往舷外的船舶水污染物排放管路未拆除、盲断或者铅封阀门，或者擅自恢复的，由船舶污染防治主管部门责令改正；拒不改正的，给予通报批评，并处1千元以上1万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_5dcb054b2bcb_54 := inBand 1000000 10000000
theorem rule_5dcb054b2bcb_54 (fen : Nat) :
    check_5dcb054b2bcb_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5dcb054b2bcb_54 999999, check_5dcb054b2bcb_54 1000000, check_5dcb054b2bcb_54 10000000, check_5dcb054b2bcb_54 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文
第五十九条　违反本条例第三十三条第一款规定，具备岸电供应条件的港口、码头、水上服务区拒绝向具备岸电使用条件的船舶提供岸电的，由交通运输主管部门责令改正；拒不改正的，处2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_5dcb054b2bcb_59 := inBand 2000000 10000000
theorem rule_5dcb054b2bcb_59 (fen : Nat) :
    check_5dcb054b2bcb_59 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5dcb054b2bcb_59 1999999, check_5dcb054b2bcb_59 2000000, check_5dcb054b2bcb_59 10000000, check_5dcb054b2bcb_59 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文
第四十六条　违反本条例第二十一条规定，爆破单位在实施爆破作业前未履行告知义务的，由爆破作业实施地县级以上人民政府地震工作主管部门给予警告；情节严重的，并处2000元以上5000元以下的罚款。
罚款区间 · 「2000元以上5000元以下的罚款」
-/
def check_2a344d7569b3_46 := inBand 200000 500000
theorem rule_2a344d7569b3_46 (fen : Nat) :
    check_2a344d7569b3_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_2a344d7569b3_46 199999, check_2a344d7569b3_46 200000, check_2a344d7569b3_46 500000, check_2a344d7569b3_46 500001) =
    (false, true, true, false) := by decide

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文
第四十七条　违反本条例第二十四条第一款第（二）项规定，未进行地震安全性评价，或者未按照地震安全性评价报告确定的抗震设防要求进行抗震设防的，由县级以上人民政府地震工作主管部门责令限期改正；逾期不改正的，处3万元以上30万元以下的罚款。
罚款区间 · 「3万元以上30万元以下的罚款」
-/
def check_2a344d7569b3_47 := inBand 3000000 30000000
theorem rule_2a344d7569b3_47 (fen : Nat) :
    check_2a344d7569b3_47 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_2a344d7569b3_47 2999999, check_2a344d7569b3_47 3000000, check_2a344d7569b3_47 30000000, check_2a344d7569b3_47 30000001) =
    (false, true, true, false) := by decide

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文
第四十八条　违反本条例第二十四条第一款第（一）、（三）、（四）项规定，对不需要进行地震安全性评价的建设工程，建设单位未按照地震工作主管部门确定的抗震设防要求进行抗震设防的，由县级以上人民政府地震工作主管部门会同有关部门责令限期改正；逾期不改正的，处1万元以上10万元以下的罚款。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_2a344d7569b3_48 := inBand 1000000 10000000
theorem rule_2a344d7569b3_48 (fen : Nat) :
    check_2a344d7569b3_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2a344d7569b3_48 999999, check_2a344d7569b3_48 1000000, check_2a344d7569b3_48 10000000, check_2a344d7569b3_48 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文
第十九条　集体协商双方应当自同意进行集体协商之日起十五日内产生协商代表。双方协商代表一经产生，应当向全体职工公告。
协商代表履行职责的期限由被代表方确定。协商代表的罢免、更换，按照协商代表产生的程序进行，并书面告知对方。
日数余量 · 「自同意进行集体协商之日起十五日内」
-/
def check_a22c73038ed0_19 := remaining .day 15
theorem rule_a22c73038ed0_19 (used : Nat) :
    (∃ r : Int, check_a22c73038ed0_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a22c73038ed0_19 .day 14, check_a22c73038ed0_19 .day 15, check_a22c73038ed0_19 .day 16, check_a22c73038ed0_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文
第二十四条　集体协商的任何一方均有权以书面形式向另一方提出集体协商要求，另一方应当自收到书面要求之日起二十日内以书面形式予以答复，无正当理由不得拒绝或者拖延。
日数余量 · 「自收到书面要求之日起二十日内」
-/
def check_a22c73038ed0_24 := remaining .day 20
theorem rule_a22c73038ed0_24 (used : Nat) :
    (∃ r : Int, check_a22c73038ed0_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_a22c73038ed0_24 .day 19, check_a22c73038ed0_24 .day 20, check_a22c73038ed0_24 .day 21, check_a22c73038ed0_24 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文
第二十九条　集体合同草案可以由集体协商一方起草或者双方共同起草，也可以由双方共同委托的第三方起草。
经集体协商达成一致的集体合同草案，应当在十五日内提交职工代表大会或者职工大会讨论，并经职工代表大会全体代表或者全体职工半数以上通过；区域性、行业性集体合同草案应当经区域性、行业性职工代表大会全体代表半数以上通过。未获通过的，应当在三十日内，由双方重新协商修改，再次提交职工代表大会或者职工大会讨论通过。
集体合同草案通过后，由双方首席代表签字。
日数余量 · 「十五日内」
-/
def check_a22c73038ed0_29 := remaining .day 15
theorem rule_a22c73038ed0_29 (used : Nat) :
    (∃ r : Int, check_a22c73038ed0_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a22c73038ed0_29 .day 14, check_a22c73038ed0_29 .day 15, check_a22c73038ed0_29 .day 16, check_a22c73038ed0_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文
第三十条　集体合同签订后，应当自双方首席代表签字之日起十日内，由用人单位一方将集体合同文本及相关材料报送有管辖权的人力资源和社会保障行政部门审查、备案。
集体合同审查的具体管辖范围由省级人力资源和社会保障行政部门另行规定。
日数余量 · 「自双方首席代表签字之日起十日内」
-/
def check_a22c73038ed0_30 := remaining .day 10
theorem rule_a22c73038ed0_30 (used : Nat) :
    (∃ r : Int, check_a22c73038ed0_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a22c73038ed0_30 .day 9, check_a22c73038ed0_30 .day 10, check_a22c73038ed0_30 .day 11, check_a22c73038ed0_30 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文
第三十一条　人力资源和社会保障行政部门应当对集体协商的主体资格和程序、集体合同的内容等进行合法性审查。
人力资源和社会保障行政部门应当自收到集体合同文本之日起十五日内，将书面审查意见送达签订集体合同双方。未提出书面异议的，集体合同即行生效。提出书面异议的，签订集体合同双方应当对提出异议的条款进行修订，重新报送审查。
签订集体合同一方或者双方不同意人力资源和社会保障行政部门提出的书面异议的，可以书面要求重新审查。人力资源和社会保障行政部门按前款规定重新审查时，应当征求同级地方总工会和用人单位代表组织的意见。
日数余量 · 「自收到集体合同文本之日起十五日内」
-/
def check_a22c73038ed0_31 := remaining .day 15
theorem rule_a22c73038ed0_31 (used : Nat) :
    (∃ r : Int, check_a22c73038ed0_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a22c73038ed0_31 .day 14, check_a22c73038ed0_31 .day 15, check_a22c73038ed0_31 .day 16, check_a22c73038ed0_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb155d8aa63e8
原文
第十五条　依法必须安装的防雷装置竣工后，建设单位应当依照规定向当地气象主管机构申请验收。其中新建、改建、扩建的建筑工程竣工验收时，建设单位申请当地气象主管机构对其防雷装置同时进行验收。未经验收或者验收不合格的，建设单位不得投入使用。
气象主管机构应当在受理验收申请之日起五个工作日内依法完成验收工作，出具验收结论，并建立验收档案。
工作日数余量 · 「五个工作日内」
-/
def check_0be4e1b69f9a_15 := remaining .workday 5
theorem rule_0be4e1b69f9a_15 (used : Nat) :
    (∃ r : Int, check_0be4e1b69f9a_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0be4e1b69f9a_15 .workday 4, check_0be4e1b69f9a_15 .workday 5, check_0be4e1b69f9a_15 .workday 6, check_0be4e1b69f9a_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文
第三十一条　非物质文化遗产代表性项目的代表性传承人应当符合下列条件：
（一）熟练掌握其传承的非物质文化遗产；
（二）在特定领域内具有代表性，并在一定区域内具有较大影响；
（三）积极开展传承活动，培养后继人才。
全部条件 · 「非物质文化遗产代表性项目的代表性传承人应当符合下列条件：」
-/
def check_2bdfbe7f95fd_31 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_2bdfbe7f95fd_31 (x1 x2 x3 : Bool) :
    check_2bdfbe7f95fd_31 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_2bdfbe7f95fd_31, and_assoc]
example : (check_2bdfbe7f95fd_31 true true true, check_2bdfbe7f95fd_31 true true false, check_2bdfbe7f95fd_31 false true true) =
    (true, false, false) := by decide

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文
第五十三条　违反本条例规定，在申报非物质文化遗产代表性项目和保护单位、代表性传承人的过程中弄虚作假的，由县级以上人民政府文化主管部门给予警告；已认定为非物质文化遗产代表性项目和保护单位或者代表性传承人的，予以撤销，责令返还保护经费和传承补贴，并处以1000元以上1万元以下罚款，有违法所得的，没收违法所得。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_2bdfbe7f95fd_53 := inBand 100000 1000000
theorem rule_2bdfbe7f95fd_53 (fen : Nat) :
    check_2bdfbe7f95fd_53 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2bdfbe7f95fd_53 99999, check_2bdfbe7f95fd_53 100000, check_2bdfbe7f95fd_53 1000000, check_2bdfbe7f95fd_53 1000001) =
    (false, true, true, false) := by decide

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文
第五十四条　违反本条例规定，非物质文化遗产代表性项目保护单位不履行职责，造成非物质文化遗产实物、资料流失或者场所损毁的，由县级以上人民政府文化主管部门处以5000元以上3万元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_2bdfbe7f95fd_54 := inBand 500000 3000000
theorem rule_2bdfbe7f95fd_54 (fen : Nat) :
    check_2bdfbe7f95fd_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_2bdfbe7f95fd_54 499999, check_2bdfbe7f95fd_54 500000, check_2bdfbe7f95fd_54 3000000, check_2bdfbe7f95fd_54 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文
第十四条　电力企业为制止窃电行为，根据法律规定中断供电的，应当符合下列条件：
（一）事先通知当事人；
（二）采取了防范设备重大损失、人身伤害的措施；
（三）不影响社会公共利益或者危害社会公共安全；
（四）不影响当事人以外的其他用户的正常用电。
全部条件 · 「电力企业为制止窃电行为，根据法律规定中断供电的，应当符合下列条件：」
-/
def check_a86c08691218_14 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_a86c08691218_14 (x1 x2 x3 x4 : Bool) :
    check_a86c08691218_14 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_a86c08691218_14, and_assoc]
example : (check_a86c08691218_14 true true true true, check_a86c08691218_14 true true true false, check_a86c08691218_14 false true true true) =
    (true, false, false) := by decide

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文
第十五条　用户对电力企业以窃电为由中断供电有异议的，可以向电力企业所在地的电力行政主管部门投诉。
受理投诉的电力行政主管部门应当在受理投诉之日起3日内作出是否恢复供电的决定。
日数余量 · 「3日内」
-/
def check_a86c08691218_15 := remaining .day 3
theorem rule_a86c08691218_15 (used : Nat) :
    (∃ r : Int, check_a86c08691218_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_a86c08691218_15 .day 2, check_a86c08691218_15 .day 3, check_a86c08691218_15 .day 4, check_a86c08691218_15 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文
第十六条　有下列情形之一的，电力企业应当及时恢复供电，最迟不得超过24小时：
（一）被中断供电的用户停止窃电行为并承担了相应责任；
（二）被中断供电的用户按照有关规定提供了担保；
（三）电力行政主管部门作出了恢复供电的决定。
任一情形 · 「有下列情形之一的，电力企业应当及时恢复供电，最迟不得超过24小时：」
-/
def check_a86c08691218_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a86c08691218_16 (x1 x2 x3 : Bool) :
    check_a86c08691218_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a86c08691218_16, and_assoc]
example : (check_a86c08691218_16 false false false, check_a86c08691218_16 false false true, check_a86c08691218_16 true false false) =
    (false, true, true) := by decide

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文
第二十三条　未成年人家庭有下列情形之一的，家庭教育指导机构应当根据需求及时提供家庭教育指导服务：
（一）未成年人实施学生欺凌行为的；
（二）留守、困境未成年人家庭，或者家庭发生重大变故、未成年人曾遭受违法犯罪侵害的；
（三）父母或者其他监护人被强制隔离戒毒、服刑或者侵犯未成年人合法权益的；
（四）父母或者其他监护人对未成年人监护教育不当或者失管失教的；
（五）其他需要提供家庭教育指导服务的情形。
任一情形 · 「未成年人家庭有下列情形之一的，家庭教育指导机构应当根据需求及时提供家庭教育指导服务：」
-/
def check_cfc90dae5a2f_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cfc90dae5a2f_23 (x1 x2 x3 x4 x5 : Bool) :
    check_cfc90dae5a2f_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cfc90dae5a2f_23, and_assoc]
example : (check_cfc90dae5a2f_23 false false false false false, check_cfc90dae5a2f_23 false false false false true, check_cfc90dae5a2f_23 true false false false false) =
    (false, true, true) := by decide

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文
第六十一条　本条例自2026年8月1日起施行。
施行日 · 「本条例自2026年8月1日起施行。」
-/
def check_cfc90dae5a2f_61 := reached 20260801
theorem rule_cfc90dae5a2f_61 (d : Nat) (h : check_cfc90dae5a2f_61 d) (later : Nat) (le : d ≤ later) :
    check_cfc90dae5a2f_61 later := reached_later h le
example : ¬ check_cfc90dae5a2f_61 20260731 ∧ check_cfc90dae5a2f_61 20260801 := by
  unfold check_cfc90dae5a2f_61 reached
  decide

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文
第三十五条　违反本条例第二十条第三项、第六项规定的，由风景名胜区管理机构责令停止违法行为，限期恢复原状或者采取其他生态修复措施，没收违法所得，并按照下列规定予以处罚：
（一）填湖建房、围湖造田、筑坝拦汊以及其他侵占和分割水面的，处5万元以上20万元以下罚款；情节严重的，处20万元以上50万元以下罚款；
（二）在禁火区内吸烟、点火、烧香、燃放烟花爆竹或者孔明灯等带有明火的空中飘移物的，给予警告，处100元以上500元以下罚款；情节严重的，处500元以上5千元以下罚款。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_bb41621a16cb_35 := inBand 5000000 20000000
theorem rule_bb41621a16cb_35 (fen : Nat) :
    check_bb41621a16cb_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_bb41621a16cb_35 4999999, check_bb41621a16cb_35 5000000, check_bb41621a16cb_35 20000000, check_bb41621a16cb_35 20000001) =
    (false, true, true, false) := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文
第十四条　食品生产者在食品生产许可证或者食品生产加工小作坊生产许可证有效期限内连续停产六个月以上的，应当在恢复生产后七日内向所在地食品安全监督管理部门备案。
日数余量 · 「七日内」
-/
def check_73230c315ebb_14 := remaining .day 7
theorem rule_73230c315ebb_14 (used : Nat) :
    (∃ r : Int, check_73230c315ebb_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_73230c315ebb_14 .day 6, check_73230c315ebb_14 .day 7, check_73230c315ebb_14 .day 8, check_73230c315ebb_14 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文
第四十七条　食品摊贩从事食品经营活动应当符合下列条件：
（一）经营场所与垃圾堆放点等污染源保持25米以上的距离，保证食品不受污染；
（二）具有符合食品卫生条件的食品制作和销售的亭（棚、车、台）等设施；
（三）提供即食食品的，应当根据食品的种类配备相应的加热、保温或者冷藏、冷冻设备；
（四）具有防尘、防虫、防蝇等设施以及密闭的废弃物收集设施；
（五）食品容器和包装材料应当清洁、无毒、无害，符合食品卫生和包装材料要求；
（六）餐具使用前按照规定清洗、消毒，不具备清洗、消毒条件的，应当使用符合规定的一次性餐饮具或者采用集中式消毒餐饮具；
（七）法律、法规规定的其他要求。
全部条件 · 「食品摊贩从事食品经营活动应当符合下列条件：」
-/
def check_73230c315ebb_47 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_73230c315ebb_47 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_73230c315ebb_47 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_73230c315ebb_47, and_assoc]
example : (check_73230c315ebb_47 true true true true true true true, check_73230c315ebb_47 true true true true true true false, check_73230c315ebb_47 false true true true true true true) =
    (true, false, false) := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文
第七十三条　违反本条例第十五条规定，在许可的经营场所以外进行保健食品销售的，由县级以上人民政府食品安全监督管理部门没收违法所得和违法经营的食品；违法经营的食品货值金额不足5000元的，处1万元以上5万元以下罚款；货值金额5000元以上的，处货值金额10倍以上20倍以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_73230c315ebb_73 := inBand 1000000 5000000
theorem rule_73230c315ebb_73 (fen : Nat) :
    check_73230c315ebb_73 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_73230c315ebb_73 999999, check_73230c315ebb_73 1000000, check_73230c315ebb_73 5000000, check_73230c315ebb_73 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文
第七十四条　违反本条例第十八条规定，网络食品交易第三方平台提供者未按照要求建立入网食品生产经营者登记、销售食品信息审核、食品安全检查、违法行为处理、投诉举报处理等管理制度的，由县级以上人民政府食品安全监督管理部门责令改正，予以警告；拒不改正的，处5000元以上3万元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_73230c315ebb_74 := inBand 500000 3000000
theorem rule_73230c315ebb_74 (fen : Nat) :
    check_73230c315ebb_74 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_73230c315ebb_74 499999, check_73230c315ebb_74 500000, check_73230c315ebb_74 3000000, check_73230c315ebb_74 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文
第七十五条　违反本条例规定，未取得食品生产加工小作坊生产许可证、小餐饮经营许可证，或者超出许可范围、许可证有效期届满未按照规定办理延续手续从事食品生产经营活动的，由县级以上人民政府食品安全监督管理部门责令改正，予以警告；拒不改正的，没收违法所得和违法经营的食品，以及用于违法生产经营的工具、设备、原料等物品，并处3000元以上3万元以下罚款。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def check_73230c315ebb_75 := inBand 300000 3000000
theorem rule_73230c315ebb_75 (fen : Nat) :
    check_73230c315ebb_75 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_73230c315ebb_75 299999, check_73230c315ebb_75 300000, check_73230c315ebb_75 3000000, check_73230c315ebb_75 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文
第七十六条　食品生产加工小作坊、小餐饮服务提供者违反本条例第二十七条规定的，由县级以上人民政府食品安全监督管理部门责令改正，予以警告；拒不改正的，处3000元以上3万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def check_73230c315ebb_76 := inBand 300000 3000000
theorem rule_73230c315ebb_76 (fen : Nat) :
    check_73230c315ebb_76 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_73230c315ebb_76 299999, check_73230c315ebb_76 300000, check_73230c315ebb_76 3000000, check_73230c315ebb_76 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文
第七十八条　违反本条例第三十六条第一款规定的，由县级以上人民政府食品安全监督管理部门没收违法所得和违法生产经营的食品，并可以没收违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足2000元的，处2000元以上1万元以下罚款；货值金额2000元以上的，处货值金额5倍以上15倍以下罚款；情节严重的，责令停产停业，直至吊销许可证。
违反本条例第四十三条规定的，由县级以上人民政府食品安全监督管理部门责令改正，予以警告；拒不改正的，处1000元以上1万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_73230c315ebb_78 := inBand 200000 1000000
theorem rule_73230c315ebb_78 (fen : Nat) :
    check_73230c315ebb_78 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_73230c315ebb_78 199999, check_73230c315ebb_78 200000, check_73230c315ebb_78 1000000, check_73230c315ebb_78 1000001) =
    (false, true, true, false) := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文
第七十九条　食品摊贩违反本条例第四十四条规定，擅自在指定的经营地点、确定的经营时段以外摆摊设点从事食品经营活动的，由县级以上人民政府城市管理部门或者承担城市管理行政执法职能的其他部门依据相关法律法规查处。
食品摊贩违反本条例第二十七条、第四十六条第三款、第四十七条和第四十八条规定的，由县级以上人民政府食品安全监督管理部门责令改正，予以警告；拒不改正的，处200元以上2000元以下罚款。
罚款区间 · 「200元以上2000元以下罚款」
-/
def check_73230c315ebb_79 := inBand 20000 200000
theorem rule_73230c315ebb_79 (fen : Nat) :
    check_73230c315ebb_79 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_73230c315ebb_79 19999, check_73230c315ebb_79 20000, check_73230c315ebb_79 200000, check_73230c315ebb_79 200001) =
    (false, true, true, false) := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文
第八十条　有下列情形之一的，由县级以上人民政府食品安全监督管理部门责令改正，予以警告；拒不改正的，处500元以上2000元以下罚款：
（一）实行统一配送经营方式的食品经营企业，在其分支机构经营场所不能查询食品台账的；
（二）食品生产经营者未按照规定建立并保存食品添加剂使用记录，未按照规定使用专用贮存设施或者未标示“食品添加剂”字样的；
（三）利用自动售货设备从事食品经营，未按照规定公示相关信息的；
（四）餐饮服务提供者未按照规定对外配送食品，从事集体用餐配送未按照规定留存配送食品样品的；
（五）提供食品生产经营、冷藏冷冻、贮存等场所的出租者，未查验食品生产经营者许可证、营业执照并留存复印件，或者发现有食品安全违法行为未及时报告的；
（六）食品交易会、展销会的举办者未按照规定建立档案的；
（七）食品生产加工小作坊未按照规定建立并保存进货、生产销售台账记录，查验相关证明的；
（八）食品生产加工小作坊、小餐饮未按照规定在其生产经营场所公示相关信息的；
（九）食品生产加工小作坊生产加工的食品未按照规定包装、标示相关信息的。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_73230c315ebb_80 := inBand 50000 200000
theorem rule_73230c315ebb_80 (fen : Nat) :
    check_73230c315ebb_80 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_73230c315ebb_80 49999, check_73230c315ebb_80 50000, check_73230c315ebb_80 200000, check_73230c315ebb_80 200001) =
    (false, true, true, false) := by decide

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文
第四十六条　高速公路经营管理者违反本条例规定，有下列情形之一的，由省人民政府交通运输主管部门责令限期改正；逾期未改正或者有其他严重情节的，可处5000元以上2万元以下的罚款：
（一）未开通足够数量的收费道口，造成车辆堵塞的；
（二）擅自减免车辆通行费的；
（三）随意停止使用照明、通风等设施，影响车辆安全通行的；
（四）未按照规定设置电子信息设备，及时向社会发布交通状况、施工作业等相关服务信息的；
（五）养护作业擅自半幅封闭道路或者中断交通的。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_b3ba3e7c2f82_46 := inBand 500000 2000000
theorem rule_b3ba3e7c2f82_46 (fen : Nat) :
    check_b3ba3e7c2f82_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b3ba3e7c2f82_46 499999, check_b3ba3e7c2f82_46 500000, check_b3ba3e7c2f82_46 2000000, check_b3ba3e7c2f82_46 2000001) =
    (false, true, true, false) := by decide

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文
第四十七条　违反本条例，未按规定开通或者擅自关闭服务区，影响高速公路运营管理的，由省人民政府交通运输主管部门责令限期改正；逾期不改正的，处1万元以上5万元以下的罚款；仍不改正的，由省人民政府交通运输主管部门指定其他专业机构代为开通，有关费用由高速公路经营管理者承担。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_b3ba3e7c2f82_47 := inBand 1000000 5000000
theorem rule_b3ba3e7c2f82_47 (fen : Nat) :
    check_b3ba3e7c2f82_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b3ba3e7c2f82_47 999999, check_b3ba3e7c2f82_47 1000000, check_b3ba3e7c2f82_47 5000000, check_b3ba3e7c2f82_47 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文
第四十八条　违反本条例规定，在高速公路上检修车辆未对高速公路及其附属设施采取保护措施的，由省人民政府交通运输主管部门责令改正；拒不改正的，可处100元以上300元以下的罚款。
罚款区间 · 「100元以上300元以下的罚款」
-/
def check_b3ba3e7c2f82_48 := inBand 10000 30000
theorem rule_b3ba3e7c2f82_48 (fen : Nat) :
    check_b3ba3e7c2f82_48 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_b3ba3e7c2f82_48 9999, check_b3ba3e7c2f82_48 10000, check_b3ba3e7c2f82_48 30000, check_b3ba3e7c2f82_48 30001) =
    (false, true, true, false) := by decide

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文
第五十条　国家工作人员有下列行为之一的，由有权机关给予处分：
（一）不依法实施行政许可的；
（二）扩大罚款范围、变更罚款标准的；
（三）收取高速公路路产损坏赔（补）偿费或者罚款不开具合法票据的；
（四）利用职务上的便利收受他人财物或者谋取其他利益的；
（五）滥用职权、徇私舞弊、故意刁难管理相对人或者强制他人接受有偿服务的；
（六）玩忽职守使国家、集体财产遭受重大损失的；
（七）发现违法行为不依法查处的；
（八）其他违规违法行为。
任一情形 · 「国家工作人员有下列行为之一的，由有权机关给予处分：」
-/
def check_b3ba3e7c2f82_50 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b3ba3e7c2f82_50 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b3ba3e7c2f82_50 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b3ba3e7c2f82_50, and_assoc]
example : (check_b3ba3e7c2f82_50 false false false false false false false false, check_b3ba3e7c2f82_50 false false false false false false false true, check_b3ba3e7c2f82_50 true false false false false false false false) =
    (false, true, true) := by decide

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文
第五十八条　违反本条例第三十条第一款第一项、第二项、第四项至第七项规定的，由国家公园管理机构责令停止违法行为、限期恢复原状或者采取其他生态修复措施，没收违法所得，处1万元以上5万元以下罚款；情节严重的，处5万元以上20万元以下罚款。
违反本条例第三十条第一款第三项规定的，由国家公园管理机构责令停止违法行为，没收违法所得，处违法所得十倍以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_c51764d30e3d_58 := inBand 1000000 5000000
theorem rule_c51764d30e3d_58 (fen : Nat) :
    check_c51764d30e3d_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c51764d30e3d_58 999999, check_c51764d30e3d_58 1000000, check_c51764d30e3d_58 5000000, check_c51764d30e3d_58 5000001) =
    (false, true, true, false) := by decide

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文
第六十条　违反本条例第三十二条规定的，由国家公园管理机构责令停止建设、限期拆除、采取生态修复措施，没收违法所得，并按照下列规定予以处罚：
（一）在严格保护区违规建设设施的，处50万元以上100万元以下罚款；
（二）在生态保育区建设生产经营设施的，处20万元以上50万元以下罚款；
（三）在游憩展示区进行大规模开发或者建设污染环境、破坏资源或者景观的生产经营设施的，处20万元以上100万元以下罚款；
（四）在传统利用区从事对自然生态系统有影响的生产经营活动的，对个人处1千元以上3千元以下罚款，对单位处1万元以上5万元以下罚款。
罚款区间 · 「50万元以上100万元以下罚款」
-/
def check_c51764d30e3d_60 := inBand 50000000 100000000
theorem rule_c51764d30e3d_60 (fen : Nat) :
    check_c51764d30e3d_60 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_c51764d30e3d_60 49999999, check_c51764d30e3d_60 50000000, check_c51764d30e3d_60 100000000, check_c51764d30e3d_60 100000001) =
    (false, true, true, false) := by decide

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文
第六十一条　违反本条例第三十三条第一款规定的，按照下列规定予以处罚：
（一）擅自在严格保护区内建设防火、科研、监测等保护设施或者擅自进入严格保护区的，由国家公园管理机构责令改正，处1千元以上5千元以下罚款；对自然资源造成破坏的，处5千元以上2万元以下罚款；
（二）擅自进入生态保育区、游憩展示区和传统利用区从事科学研究、教学实习和标本采集的，由国家公园管理机构责令限期改正；逾期未改正的，处1万元以上5万元以下罚款；
（三）擅自在游憩展示区和传统利用区内拍摄影视作品、举办大型群众性活动的，由国家公园管理机构责令限期改正；逾期未改正的，处2千元以上1万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_c51764d30e3d_61 := inBand 1000000 5000000
theorem rule_c51764d30e3d_61 (fen : Nat) :
    check_c51764d30e3d_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c51764d30e3d_61 999999, check_c51764d30e3d_61 1000000, check_c51764d30e3d_61 5000000, check_c51764d30e3d_61 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
