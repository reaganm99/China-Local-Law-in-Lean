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

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文
第十八条　在历史文化名城保护规划范围内不得有下列行为：（一）违反保护规划进行拆除或者建设；（二）改变保护规划确定的土地使用功能；（三）突破建筑高度、容积率等控制指标，违反建筑体量、色彩等要求；（四）其他不符合保护规划的行为。
禁止行为 · 「在历史文化名城保护规划范围内不得有下列行为：」
-/
def check_cdd50cb917f6_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cdd50cb917f6_18 (x1 x2 x3 x4 : Bool) :
    check_cdd50cb917f6_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cdd50cb917f6_18, and_assoc]
example : (check_cdd50cb917f6_18 false false false false, check_cdd50cb917f6_18 false false false true, check_cdd50cb917f6_18 true false false false) =
    (false, true, true) := by decide

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文
第三十二条　违反本条例规定，未经批准维护和修缮历史建筑，造成历史风貌破坏的，由市规划行政部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，市规划行政部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处5万元以上10万元以下的罚款，对个人并处1万元以上5万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_cdd50cb917f6_32 := inBand 5000000 10000000
theorem rule_cdd50cb917f6_32 (fen : Nat) :
    check_cdd50cb917f6_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_cdd50cb917f6_32 4999999, check_cdd50cb917f6_32 5000000, check_cdd50cb917f6_32 10000000, check_cdd50cb917f6_32 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文
第三十三条　违反本条例规定，损坏或者擅自迁移、拆除历史建筑的，由市规划行政部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，市规划行政部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处20万元以上50万元以下的罚款，对个人并处10万元以上20万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「20万元以上50万元以下的罚款」
-/
def check_cdd50cb917f6_33 := inBand 20000000 50000000
theorem rule_cdd50cb917f6_33 (fen : Nat) :
    check_cdd50cb917f6_33 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_cdd50cb917f6_33 19999999, check_cdd50cb917f6_33 20000000, check_cdd50cb917f6_33 50000000, check_cdd50cb917f6_33 50000001) =
    (false, true, true, false) := by decide

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文
第三十四条　违反本条例规定，擅自在历史文化街区内新建、扩建、改建各类违反保护规划要求的建筑物、构筑物和其他设施，造成历史文化街区的传统风貌或者地方民族特色破坏的，由市规划行政部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，市规划行政部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处5万元以上10万元以下的罚款，对个人并处1万元以上5万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_cdd50cb917f6_34 := inBand 5000000 10000000
theorem rule_cdd50cb917f6_34 (fen : Nat) :
    check_cdd50cb917f6_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_cdd50cb917f6_34 4999999, check_cdd50cb917f6_34 5000000, check_cdd50cb917f6_34 10000000, check_cdd50cb917f6_34 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文
第六十条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_1374f146715e_60 := reached 20240101
theorem rule_1374f146715e_60 (d : Nat) (h : check_1374f146715e_60 d) (later : Nat) (le : d ≤ later) :
    check_1374f146715e_60 later := reached_later h le
example : ¬ check_1374f146715e_60 20231231 ∧ check_1374f146715e_60 20240101 := by
  unfold check_1374f146715e_60 reached
  decide

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文
第九条　新设立的单位应当自单位设立之日起30日内到管理中心办理缴存登记，并自登记之日起20日内持管理中心的审核文件，到受委托银行为本单位职工办理住房公积金账户设立手续。
日数余量 · 「自单位设立之日起30日内」
-/
def check_6ea5e7686920_9 := remaining .day 30
theorem rule_6ea5e7686920_9 (used : Nat) :
    (∃ r : Int, check_6ea5e7686920_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6ea5e7686920_9 .day 29, check_6ea5e7686920_9 .day 30, check_6ea5e7686920_9 .day 31, check_6ea5e7686920_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文
第十三条　职工个人缴存的住房公积金，由所在单位每月从其工资中代扣代缴。单位应当于每月发放职工工资之日起5日内将单位缴存的和为职工代缴的住房公积金汇缴到住房公积金专户内，由受委托银行及管理中心计入职工住房公积金账户。
日数余量 · 「5日内」
-/
def check_6ea5e7686920_13 := remaining .day 5
theorem rule_6ea5e7686920_13 (used : Nat) :
    (∃ r : Int, check_6ea5e7686920_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_6ea5e7686920_13 .day 4, check_6ea5e7686920_13 .day 5, check_6ea5e7686920_13 .day 6, check_6ea5e7686920_13 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文
第十九条　单位合并、分立的，原单位应当自发生合并或者分立之日起30日内，到
管理中心办理住房公积金变更登记，并自办妥变更登记之日起20日内持管理中心的审核文件，为单位职工办理住房公积金账户转移手续。
日数余量 · 「自发生合并或者分立之日起30日内」
-/
def check_6ea5e7686920_19 := remaining .day 30
theorem rule_6ea5e7686920_19 (used : Nat) :
    (∃ r : Int, check_6ea5e7686920_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6ea5e7686920_19 .day 29, check_6ea5e7686920_19 .day 30, check_6ea5e7686920_19 .day 31, check_6ea5e7686920_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文
第二十条　单位撤销、解散、破产的，原单位或者清算组织应当自发生上述情况之日起30日内到管理中心办理住房公积金注销登记，并自办妥注销登记之日起20日内持管理中心的审核文件，办理住房公积金账户转移手续，将职工住房公积金转入管理中心指定的封存账户，实行集中封存。
日数余量 · 「自发生上述情况之日起30日内」
-/
def check_6ea5e7686920_20 := remaining .day 30
theorem rule_6ea5e7686920_20 (used : Nat) :
    (∃ r : Int, check_6ea5e7686920_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6ea5e7686920_20 .day 29, check_6ea5e7686920_20 .day 30, check_6ea5e7686920_20 .day 31, check_6ea5e7686920_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文
第二十一条　单位与职工终止劳动关系的，单位应当自劳动关系终止之日起30日内到管理中心办理变更登记，并持管理中心的审核文件，将职工住房公积金转入管理中心指定的封存账户，实行集中封存。单位与职工停止工资关系但尚未解除劳动关系的，单位应当自停止工资关系之日起30日内，到管理中心办理住房公积金账户封存手续，待工资关系恢复时，再办理启封手续，恢复缴存。
日数余量 · 「自劳动关系终止之日起30日内」
-/
def check_6ea5e7686920_21 := remaining .day 30
theorem rule_6ea5e7686920_21 (used : Nat) :
    (∃ r : Int, check_6ea5e7686920_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6ea5e7686920_21 .day 29, check_6ea5e7686920_21 .day 30, check_6ea5e7686920_21 .day 31, check_6ea5e7686920_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文
第二十二条　单位职工调出的，调出单位应当在职工调出之日起30日内，到管理中心办理变更登记，并持管理中心的审核文件，到受委托银行办理职工住房公积金账户转移手续。
日数余量 · 「30日内」
-/
def check_6ea5e7686920_22 := remaining .day 30
theorem rule_6ea5e7686920_22 (used : Nat) :
    (∃ r : Int, check_6ea5e7686920_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6ea5e7686920_22 .day 29, check_6ea5e7686920_22 .day 30, check_6ea5e7686920_22 .day 31, check_6ea5e7686920_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文
第二十三条　经批准缓缴住房公积金的单位，自批准之日起15日内，凭批准文件到管理中心办理缓缴登记，再到受委托银行办理账户封存手续。缓缴住房公积金的单位在批准期限内经济效益好转的或者批准期限到期后30日内，应当到管理中心办理住房公积金账户启封手续；批准期限到期后，仍需缓缴的，应当自到期之日起30日内重新办理缓缴审批手续和续封手续。
日数余量 · 「自批准之日起15日内」
-/
def check_6ea5e7686920_23 := remaining .day 15
theorem rule_6ea5e7686920_23 (used : Nat) :
    (∃ r : Int, check_6ea5e7686920_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6ea5e7686920_23 .day 14, check_6ea5e7686920_23 .day 15, check_6ea5e7686920_23 .day 16, check_6ea5e7686920_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文
第二十五条　职工提取住房公积金的，应当出具有关证件和证明，向管理中心提出申请，管理中心应当自受理之日起3日内作出准予提取或者不准提取的决定，并通知申请人；准予提取的，由受委托银行办理支付手续。
日数余量 · 「自受理之日起3日内」
-/
def check_6ea5e7686920_25 := remaining .day 3
theorem rule_6ea5e7686920_25 (used : Nat) :
    (∃ r : Int, check_6ea5e7686920_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_6ea5e7686920_25 .day 2, check_6ea5e7686920_25 .day 3, check_6ea5e7686920_25 .day 4, check_6ea5e7686920_25 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文
第二十六条　缴存住房公积金的职工，在购买、建造、翻建、大修自住住房时，可以向管理中心申请住房公积金贷款，并提供担保。管理中心应当自受理申请之日起15日内作出准予贷款或者不准贷款的决定，并通知申请人；准予贷款的，由受委托银行办理贷款手续。住房公积金贷款的风险，由管理中心承担。
日数余量 · 「自受理申请之日起15日内」
-/
def check_6ea5e7686920_26 := remaining .day 15
theorem rule_6ea5e7686920_26 (used : Nat) :
    (∃ r : Int, check_6ea5e7686920_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6ea5e7686920_26 .day 14, check_6ea5e7686920_26 .day 15, check_6ea5e7686920_26 .day 16, check_6ea5e7686920_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文
第三十四条　职工、单位有权查询本人、本单位住房公积金的缴存、提取等情况，管理中心和受委托银行不得拒绝。职工、单位对住房公积金账户内的存储余额有异议的，可以申请受委托银行复核；对复核结果有异议的，可以申请管理中心重新复核。受委托银行、管理中心应当自收到申请之日起5日内给予书面答复。
日数余量 · 「自收到申请之日起5日内」
-/
def check_6ea5e7686920_34 := remaining .day 5
theorem rule_6ea5e7686920_34 (used : Nat) :
    (∃ r : Int, check_6ea5e7686920_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_6ea5e7686920_34 .day 4, check_6ea5e7686920_34 .day 5, check_6ea5e7686920_34 .day 6, check_6ea5e7686920_34 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文
第三十五条　违反本条例的规定，单位不办理住房公积金缴存登记、变更登记或者不为本单位职工办理住房公积金账户设立手续的，由管理中心责令限期办理；逾期不办理的，处以1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_6ea5e7686920_35 := inBand 1000000 5000000
theorem rule_6ea5e7686920_35 (fen : Nat) :
    check_6ea5e7686920_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6ea5e7686920_35 999999, check_6ea5e7686920_35 1000000, check_6ea5e7686920_35 5000000, check_6ea5e7686920_35 5000001) =
    (false, true, true, false) := by decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文
第九条　在公路上及公路用地范围内禁止下列行为：（一）设置路障、棚屋、摊点、招牌、加油站以及维修、洗车、停车场点；（二）填塞、挖掘排水沟，在公路桥（涵）或者排水沟筑坝、设置闸门；（三）在公路桥梁铺设输送易燃、易爆、有毒气体和液体的管道；（四）采矿、取土、挖沙、养鱼、种植作物、烧窑、制坯、沤肥、打场、晒物、燃烧物品、排放污水；（五）倾倒和堆放垃圾、淤泥、杂物或者其他非公路养护施工材料；（六）利用车辆占路经营；（七）机动车制造、维修和检测单位将公路作为检
验机动车制动性能的试车场地；（八）其他损坏、污染公路和影响公路畅通的行为。
禁止行为 · 「在公路上及公路用地范围内禁止下列行为：」
-/
def check_1dd93ce1ee1b_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1dd93ce1ee1b_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1dd93ce1ee1b_9 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1dd93ce1ee1b_9, and_assoc]
example : (check_1dd93ce1ee1b_9 false false false false false false false false, check_1dd93ce1ee1b_9 false false false false false false false true, check_1dd93ce1ee1b_9 true false false false false false false false) =
    (false, true, true) := by decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文
第二十七条　违反本条例第九条第（一）（二）（五）（六）（七）项规定，造成公路路面损坏、污染或者影响公路畅通的，按照管理权限，由交通行政主管部门责令其停止违法行为，并视情节轻重处以罚款：（一）设置摊点、招牌的，处以20元以上200元以下罚款；（二）利用机动车占路经营的，处以50元以上200元以下罚款；（三）倾倒和堆放垃圾、淤泥或者其他非公路养护施工材料的，处以500元以上5000元以下罚款；（四）填塞、挖掘排水沟的，处以100元以上500元以下罚款；（五）设置路障、棚屋的，处以300元以上1000元以下罚款；（六）在公路桥（涵）或者排水沟筑坝、设置闸门的，处以500元以上2000元以下罚款；（七）设置加油站以及维修、洗车、停车场点的，处以1000元以上3000元以下罚款；（八）机动车制造、维修和检测单位将公路作为检验机动车制动性能的试车场地的，处以3000元以上5000元以下罚款。
罚款区间 · 「20元以上200元以下罚款」
-/
def check_1dd93ce1ee1b_27 := inBand 2000 20000
theorem rule_1dd93ce1ee1b_27 (fen : Nat) :
    check_1dd93ce1ee1b_27 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_1dd93ce1ee1b_27 1999, check_1dd93ce1ee1b_27 2000, check_1dd93ce1ee1b_27 20000, check_1dd93ce1ee1b_27 20001) =
    (false, true, true, false) := by decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文
第二十八条　违反本条例第九条第（四）项规定，从事危及公路安全作业的，按照管理权限，由交通行政主管部门责令其停止违法行为，并视情节轻重处以罚款：（一）沤肥、打场、晒物、燃烧物品的，处以50元以上500元以下罚款；（二）采矿、取土、挖沙、养鱼、种植作物、烧窑、制坯、排放污水的，由交通行政主管部门责令其停止违法行为，处以1000元以上1万元以下罚款。
罚款区间 · 「50元以上500元以下罚款」
-/
def check_1dd93ce1ee1b_28 := inBand 5000 50000
theorem rule_1dd93ce1ee1b_28 (fen : Nat) :
    check_1dd93ce1ee1b_28 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_1dd93ce1ee1b_28 4999, check_1dd93ce1ee1b_28 5000, check_1dd93ce1ee1b_28 50000, check_1dd93ce1ee1b_28 50001) =
    (false, true, true, false) := by decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文
第三十条　违反本条例第十一条规定，未经批准在公路上增设平面交叉道口的，按照管理权限，由交通行政主管部门责令其恢复原状，并处以3万元以上5万元以下罚款。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def check_1dd93ce1ee1b_30 := inBand 3000000 5000000
theorem rule_1dd93ce1ee1b_30 (fen : Nat) :
    check_1dd93ce1ee1b_30 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_1dd93ce1ee1b_30 2999999, check_1dd93ce1ee1b_30 3000000, check_1dd93ce1ee1b_30 5000000, check_1dd93ce1ee1b_30 5000001) =
    (false, true, true, false) := by decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文
第三十一条　违反本条例第十二条规定，在大中型公路桥梁和渡口周围200米、小型公路桥（涵）周围80米、公路隧道上方和洞口外100米范围内，以及在公路两侧限定距离内从事危及公路安全作业的，按照管理权限，由交通行政主管部门责令其停止违法行为，并处以罚款：（一）倾倒垃圾、污物、堆放或者倒运物资的，处以500元以上1万元以下罚款；（二）爆破、采石、取土、挖沙、擅自压缩或者扩宽河床的，处以1万元以上3万元以下罚款。
罚款区间 · 「500元以上1万元以下罚款」
-/
def check_1dd93ce1ee1b_31 := inBand 50000 1000000
theorem rule_1dd93ce1ee1b_31 (fen : Nat) :
    check_1dd93ce1ee1b_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 950000 :=
  offset_iff 50000 1000000 fen (by decide)
example : (check_1dd93ce1ee1b_31 49999, check_1dd93ce1ee1b_31 50000, check_1dd93ce1ee1b_31 1000000, check_1dd93ce1ee1b_31 1000001) =
    (false, true, true, false) := by decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文
第三十二条　违反本条例第十三条规定，未经同意或者未按照公路工程技术标准的要求跨越、穿越公路修建桥梁、渡槽或者架设、埋设管线、电缆等设施，以及在公路用地范围内架设、埋设管线、电缆的，按照管理权限，由交通行政主管部门责令其停止违法行为，并处以1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_1dd93ce1ee1b_32 := inBand 1000000 3000000
theorem rule_1dd93ce1ee1b_32 (fen : Nat) :
    check_1dd93ce1ee1b_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_1dd93ce1ee1b_32 999999, check_1dd93ce1ee1b_32 1000000, check_1dd93ce1ee1b_32 3000000, check_1dd93ce1ee1b_32 3000001) =
    (false, true, true, false) := by decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文
第三十三条　违反本条例第十四条规定，未经批准超过公路、公路桥梁、公路隧道的限载、限高、限宽、限长标准的车辆，在有限定标准的公路、公路桥梁上或者公路隧道内行驶的，按照管理权限，由交通行政主管部门责令其停止违法行为，并处以1000元以上3万元以下罚款。
罚款区间 · 「1000元以上3万元以下罚款」
-/
def check_1dd93ce1ee1b_33 := inBand 100000 3000000
theorem rule_1dd93ce1ee1b_33 (fen : Nat) :
    check_1dd93ce1ee1b_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_1dd93ce1ee1b_33 99999, check_1dd93ce1ee1b_33 100000, check_1dd93ce1ee1b_33 3000000, check_1dd93ce1ee1b_33 3000001) =
    (false, true, true, false) := by decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文
第三十四条　违反本条例第十五条规定，未经批准，铁轮车、履带车和其他可能损害公路路面的机具，在公路上行驶的，按照管理权限，由交通行政主管部门责令其停止违法行为，并处以1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_1dd93ce1ee1b_34 := inBand 100000 1000000
theorem rule_1dd93ce1ee1b_34 (fen : Nat) :
    check_1dd93ce1ee1b_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_1dd93ce1ee1b_34 99999, check_1dd93ce1ee1b_34 100000, check_1dd93ce1ee1b_34 1000000, check_1dd93ce1ee1b_34 1000001) =
    (false, true, true, false) := by decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文
第三十五条　违反本条例第十六条规定，造成公路损坏，责任者未及时向交通行政主管部门报告的，按照管理权限，由交通行政主管部门处以500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_1dd93ce1ee1b_35 := inBand 50000 100000
theorem rule_1dd93ce1ee1b_35 (fen : Nat) :
    check_1dd93ce1ee1b_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_1dd93ce1ee1b_35 49999, check_1dd93ce1ee1b_35 50000, check_1dd93ce1ee1b_35 100000, check_1dd93ce1ee1b_35 100001) =
    (false, true, true, false) := by decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文
第三十六条　违反本条例第二十条规定，损坏、擅自移动、涂改公路附属设施，可能危及公路安全的，按照管理权限，由交通行政主管部门责令其停止或者纠正违法行为，并处以1000元以上3万元以下罚款。
罚款区间 · 「1000元以上3万元以下罚款」
-/
def check_1dd93ce1ee1b_36 := inBand 100000 3000000
theorem rule_1dd93ce1ee1b_36 (fen : Nat) :
    check_1dd93ce1ee1b_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_1dd93ce1ee1b_36 99999, check_1dd93ce1ee1b_36 100000, check_1dd93ce1ee1b_36 3000000, check_1dd93ce1ee1b_36 3000001) =
    (false, true, true, false) := by decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文
第三十八条　违反本条例第二十三条规定，损坏、擅自挪动公路两侧建筑控制区的标桩和界桩的，按照管理权限，由交通行政主管部门责令其停止或者纠正违法行为，并处以100元以上1000元以下罚款。
罚款区间 · 「100元以上1000元以下罚款」
-/
def check_1dd93ce1ee1b_38 := inBand 10000 100000
theorem rule_1dd93ce1ee1b_38 (fen : Nat) :
    check_1dd93ce1ee1b_38 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_1dd93ce1ee1b_38 9999, check_1dd93ce1ee1b_38 10000, check_1dd93ce1ee1b_38 100000, check_1dd93ce1ee1b_38 100001) =
    (false, true, true, false) := by decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文
第三十九条　违反本条例第二十二条、第二十四条规定，在公路两侧建筑控制区内修建建筑物、地面构筑物或者擅自埋设管线、电缆等设施的，按照管理权限，由交通行政主管部门责令其限期拆除，并处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_1dd93ce1ee1b_39 := inBand 1000000 5000000
theorem rule_1dd93ce1ee1b_39 (fen : Nat) :
    check_1dd93ce1ee1b_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1dd93ce1ee1b_39 999999, check_1dd93ce1ee1b_39 1000000, check_1dd93ce1ee1b_39 5000000, check_1dd93ce1ee1b_39 5000001) =
    (false, true, true, false) := by decide

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文
第十条　养犬人应当在取得犬之日起十五日内，携犬到畜牧兽医行政部门授权的宠物诊疗单位对犬进行健康检查，注射预防狂犬病疫苗，领取宠物健康免疫证。动物疫病预防控制机构应当将犬的免疫有效期和再次注射狂犬病疫苗的时间告知养犬人。宠物健康免疫证由畜牧兽医行政部门统一印制。
日数余量 · 「十五日内」
-/
def check_c11c48ceb4c5_10 := remaining .day 15
theorem rule_c11c48ceb4c5_10 (used : Nat) :
    (∃ r : Int, check_c11c48ceb4c5_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c11c48ceb4c5_10 .day 14, check_c11c48ceb4c5_10 .day 15, check_c11c48ceb4c5_10 .day 16, check_c11c48ceb4c5_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文
第十一条　养犬人应当在取得宠物健康免疫证后，携带相关材料到住所所在地公安派出所申领养犬许可证。公安派出所应当在十五个工作日内办理完毕，对符合养犬规定的，发给养犬许可证和犬牌。饲养幼犬的，应当在犬龄满三个月时的三十日内申请办理养犬许可证。养犬许可证、犬牌等犬身份标识由市公安机关统一印制或者设置。
工作日数余量 · 「十五个工作日内」
-/
def check_c11c48ceb4c5_11 := remaining .workday 15
theorem rule_c11c48ceb4c5_11 (used : Nat) :
    (∃ r : Int, check_c11c48ceb4c5_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_c11c48ceb4c5_11 .workday 14, check_c11c48ceb4c5_11 .workday 15, check_c11c48ceb4c5_11 .workday 16, check_c11c48ceb4c5_11 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文
第十五条　犬死亡或者失踪的，养犬人应当到原许可机关办理注销手续。养犬人因故确需放弃所饲养犬的，应当及时将犬送交犬留置所，并到原许可机关办理注销手续。养犬人将犬转让给他人的，受让人应当自转让之日起十五日内到原许可机关办理变更登记。养犬人丢失养犬许可证的，应当自丢失之日起十五日内到原许可机关申请补发。
日数余量 · 「自转让之日起十五日内」
-/
def check_c11c48ceb4c5_15 := remaining .day 15
theorem rule_c11c48ceb4c5_15 (used : Nat) :
    (∃ r : Int, check_c11c48ceb4c5_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c11c48ceb4c5_15 .day 14, check_c11c48ceb4c5_15 .day 15, check_c11c48ceb4c5_15 .day 16, check_c11c48ceb4c5_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文
第二十一条　违反本条例第十六条规定，有下列行为之一的，由公安机关处五十元以上二百元以下罚款：（一）携犬进入禁止进入的公共场所的；（二）携犬乘坐除小型出租汽车以外的公共交通工具的。
任一情形 · 「违反本条例第十六条规定，有下列行为之一的，由公安机关处五十元以上二百元以下罚款：」
-/
def check_c11c48ceb4c5_21 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c11c48ceb4c5_21 (x1 x2 : Bool) :
    check_c11c48ceb4c5_21 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c11c48ceb4c5_21]
example : (check_c11c48ceb4c5_21 false false, check_c11c48ceb4c5_21 false true, check_c11c48ceb4c5_21 true false) =
    (false, true, true) := by decide

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文
第二十五条　再生资源利用企业在领取营业执照后的15日内，应当向所在地再生资源管理机构备案。
日数余量 · 「15日内」
-/
def check_66861cdfde92_25 := remaining .day 15
theorem rule_66861cdfde92_25 (used : Nat) :
    (∃ r : Int, check_66861cdfde92_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_66861cdfde92_25 .day 14, check_66861cdfde92_25 .day 15, check_66861cdfde92_25 .day 16, check_66861cdfde92_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文
第三十二条　违反本条例第十二条规定，经营者在禁止设立再生资源回收站（点）区域设立站（点）的，由再生资源管理机构责令限期改正；逾期未改正的，予以取缔，并可处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_66861cdfde92_32 := inBand 200000 1000000
theorem rule_66861cdfde92_32 (fen : Nat) :
    check_66861cdfde92_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_66861cdfde92_32 199999, check_66861cdfde92_32 200000, check_66861cdfde92_32 1000000, check_66861cdfde92_32 1000001) =
    (false, true, true, false) := by decide

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文
第三十四条　违反本条例第十三条第二款规定，经营者未向再生资源管理机构办理备案手续的，由再生资源管理机构责令限期补办；逾期未补办的，责令停止营业，并可处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_66861cdfde92_34 := inBand 200000 1000000
theorem rule_66861cdfde92_34 (fen : Nat) :
    check_66861cdfde92_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_66861cdfde92_34 199999, check_66861cdfde92_34 200000, check_66861cdfde92_34 1000000, check_66861cdfde92_34 1000001) =
    (false, true, true, false) := by decide

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文
第三十五条　违反本条例第十六条规定，单位和个人在回收站（点）对再生资源进行拆解、清洗等加工业务，影响环境的，由再生资源管理机构责令改正；逾期未改正的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_66861cdfde92_35 := inBand 50000 100000
theorem rule_66861cdfde92_35 (fen : Nat) :
    check_66861cdfde92_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_66861cdfde92_35 49999, check_66861cdfde92_35 50000, check_66861cdfde92_35 100000, check_66861cdfde92_35 100001) =
    (false, true, true, false) := by decide

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文
第十四条　农田水利设施有下列情形之一的，应当按照有关规定及时处置，消除安全隐患，并将相关情况告知市或者区、县（市）人民政府水行政主管部门：
（一）超过设计使用年限的；
（二）灌溉排水功能基本丧失的；
（三）严重毁坏而无法继续使用的；
（四）法律、法规规定的其他情形。
任一情形 · 「农田水利设施有下列情形之一的，应当按照有关规定及时处置，消除安全隐患，并将相关情况告知市或者区、县（市）人民政府水行政主管部门：」
-/
def check_3bf5821a4a0a_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3bf5821a4a0a_14 (x1 x2 x3 x4 : Bool) :
    check_3bf5821a4a0a_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3bf5821a4a0a_14, and_assoc]
example : (check_3bf5821a4a0a_14 false false false false, check_3bf5821a4a0a_14 false false false true, check_3bf5821a4a0a_14 true false false false) =
    (false, true, true) := by decide

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文
第十六条　禁止危害农田水利设施的下列行为：
（一）侵占、损毁农田水利设施；
（二）危害农田水利设施安全的爆破、打井、采石、取土等活动；
（三）堆放阻碍蓄水、输水、排水的物体；
（四）建设妨碍蓄水、输水、排水的建筑物和构筑物；
（五）向塘坝、沟渠排放污水、倾倒垃圾以及其他废弃物；
（六）法律、法规规定的其他危害农田水利设施的行为。
禁止行为 · 「禁止危害农田水利设施的下列行为：」
-/
def check_3bf5821a4a0a_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3bf5821a4a0a_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3bf5821a4a0a_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3bf5821a4a0a_16, and_assoc]
example : (check_3bf5821a4a0a_16 false false false false false false, check_3bf5821a4a0a_16 false false false false false true, check_3bf5821a4a0a_16 true false false false false false) =
    (false, true, true) := by decide

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文
第二十四条　自劳动争议调解组织收到调解申请之日起十五日内未达成调解协议的，劳动争议调解组织应当终止调解，[当事人可以依法申请仲裁]{.smallcaps}。但是，对于情况复杂或者接近调解成功，并且双方当事人同意延长期限的，经劳动争议调解组织负责人批准可以延长期限，延长期限不得超过十五日。
日数余量 · 「自劳动争议调解组织收到调解申请之日起十五日内」
-/
def check_e4657d5ccd5d_24 := remaining .day 15
theorem rule_e4657d5ccd5d_24 (used : Nat) :
    (∃ r : Int, check_e4657d5ccd5d_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e4657d5ccd5d_24 .day 14, check_e4657d5ccd5d_24 .day 15, check_e4657d5ccd5d_24 .day 16, check_e4657d5ccd5d_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文
第二十八条　经人民调解委员会调解达成调解协议后，双方当事人认为有必要的，可以自调解协议生效之日起三十日内共同向人民法院申请司法确认。
日数余量 · 「自调解协议生效之日起三十日内」
-/
def check_e4657d5ccd5d_28 := remaining .day 30
theorem rule_e4657d5ccd5d_28 (used : Nat) :
    (∃ r : Int, check_e4657d5ccd5d_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e4657d5ccd5d_28 .day 29, check_e4657d5ccd5d_28 .day 30, check_e4657d5ccd5d_28 .day 31, check_e4657d5ccd5d_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文
第十三条　在本条例第十二条第二款规定的范围内进行基本建设工程，建设单位应当在取得建设项目选址意见书后，向市文物行政部门书面申请考古勘探。市文物行政部门自接到申请之日起，应当在30日内出具考古勘探意见书。市规划行政部门应当在接到考古勘探意见书后决定是否向建设单位核发建设工程规划许可证。
日数余量 · 「30日内」
-/
def check_37542dca459f_13 := remaining .day 30
theorem rule_37542dca459f_13 (used : Nat) :
    (∃ r : Int, check_37542dca459f_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_37542dca459f_13 .day 29, check_37542dca459f_13 .day 30, check_37542dca459f_13 .day 31, check_37542dca459f_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文
第十七条　违反本条例第六条规定，对文物保护单位的保护范围内的非文物建筑物、构筑物进行改建、扩建的，由市文物行政部门责令改正，造成严重后果的，并处5万元以上50万元以下罚款。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_37542dca459f_17 := inBand 5000000 50000000
theorem rule_37542dca459f_17 (fen : Nat) :
    check_37542dca459f_17 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_37542dca459f_17 4999999, check_37542dca459f_17 5000000, check_37542dca459f_17 50000000, check_37542dca459f_17 50000001) =
    (false, true, true, false) := by decide

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文
第十八条　违反本条例第八条规定，在文物保护单位的建设控制地带内新建、改建、扩建建筑物和其他设施，其设计方案未经文物行政部门同意后报经规划行政部门批准，对文物保护单位的环境和历史风貌造成破坏的，由市文物行政部门责令改正，造成严重后果的，并处5万元以上50万元以下罚款。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_37542dca459f_18 := inBand 5000000 50000000
theorem rule_37542dca459f_18 (fen : Nat) :
    check_37542dca459f_18 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_37542dca459f_18 4999999, check_37542dca459f_18 5000000, check_37542dca459f_18 50000000, check_37542dca459f_18 50000001) =
    (false, true, true, false) := by decide

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文
第十九条　违反本条例第十一条规定，改变不可移动文物的建筑立面、结构体系、基本平面布局和有特色的内部装饰的，由市文物行政部门责令改正，造成严重后果的，并处5万元以上50万元以下罚款。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_37542dca459f_19 := inBand 5000000 50000000
theorem rule_37542dca459f_19 (fen : Nat) :
    check_37542dca459f_19 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_37542dca459f_19 4999999, check_37542dca459f_19 5000000, check_37542dca459f_19 50000000, check_37542dca459f_19 50000001) =
    (false, true, true, false) := by decide

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文
第三十九条　禁止下列危害地铁设施设备安全的行为：
（一）损坏地铁相关设施设备；
（二）干扰机电设备、电缆、通信信号系统；
（三）伪造、损坏、遮盖、擅自移动地铁线路安全标志以及防护监测设施设备；
（四）在地铁出入口、风亭、电梯等设施五十米范围内放置爆炸性、毒害性、放射性、腐蚀性物质或者其他危险品；
（五）在地铁地面线路弯道内侧，修建妨碍行车瞭望的建（构）筑物，种植妨碍行车瞭望的树木；
（六）其他危害地铁设施设备安全的行为。
禁止行为 · 「禁止下列危害地铁设施设备安全的行为：」
-/
def check_7cf88e5d32b3_39 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7cf88e5d32b3_39 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7cf88e5d32b3_39 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7cf88e5d32b3_39, and_assoc]
example : (check_7cf88e5d32b3_39 false false false false false false, check_7cf88e5d32b3_39 false false false false false true, check_7cf88e5d32b3_39 true false false false false false) =
    (false, true, true) := by decide

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文
第四十七条　违反本条例第二十四条规定，施工单位未制定安全防护方案并严格按照安全防护方案组织施工的，由建设主管部门责令限期改正，逾期未改正的，责令停业整顿，并处五万元以上十万元以下的罚款；造成重大安全事故，构成犯罪的，对直接责任人员，依照刑法有关规定追究刑事责任；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_7cf88e5d32b3_47 := inBand 5000000 10000000
theorem rule_7cf88e5d32b3_47 (fen : Nat) :
    check_7cf88e5d32b3_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7cf88e5d32b3_47 4999999, check_7cf88e5d32b3_47 5000000, check_7cf88e5d32b3_47 10000000, check_7cf88e5d32b3_47 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文
第四十八条　地铁运营单位有下列行为之一的，由市交通主管部门责令改正，可以处以五千元以上一万元以下罚款： 
（一）违反本条例第二十六条规定，未编制运行计划或者运行计划未报备案的。
（二）违反本条例第三十四条第一款规定，未报告运营数据的。
（三）违反本条例第三十七条规定，未建立健全安全生产管理制度和操作规程，落实安全防范措施；未对从业人员进行安全生产教育培训；驾驶、调度等岗位的工作人员未经考核上岗的。
（四）违反本条例第三十八条第一款规定，未采取地铁运行安全防护技术和监测措施，未定期对地铁车站、隧道、高架道路（含桥梁）等建（构）筑物及其他地铁设施设备进行安全性检查和评价的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_7cf88e5d32b3_48 := inBand 500000 1000000
theorem rule_7cf88e5d32b3_48 (fen : Nat) :
    check_7cf88e5d32b3_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_7cf88e5d32b3_48 499999, check_7cf88e5d32b3_48 500000, check_7cf88e5d32b3_48 1000000, check_7cf88e5d32b3_48 1000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文
第十八条　建设单位在申请办理建设工程规划许可证之前，应当按照城乡规划主管部门提出的规划条件和设计要求，委托具有相应资质的设计单位编制修建性详细规划或者建设工程设计方案总平面图。铁路、公路、道路、城市轨道交通、桥梁、河道以及长度大于两千米的各类管线等工程建设项目，应当编制工程规划设计方案。城乡规划主管部门应当在十五日内，对修建性详细规划、建设工程设计方案总平面图、工程规划设计方案进行审定，并依法将经审定的设计方案予以公布。建设单位依据经审定的修建性详细规划、建设工程设计方案总平面图、工程规划设计方案，委托具有相应资质的设计单位编制建设工程设计方案，报城乡规划主管部门审定。城乡规划主管部门应当在十日内予以审定。
日数余量 · 「十五日内」
-/
def check_3b41a35a9a30_18 := remaining .day 15
theorem rule_3b41a35a9a30_18 (used : Nat) :
    (∃ r : Int, check_3b41a35a9a30_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3b41a35a9a30_18 .day 14, check_3b41a35a9a30_18 .day 15, check_3b41a35a9a30_18 .day 16, check_3b41a35a9a30_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文
第二十八条　有下列情形之一的，城乡规划组织编制机关可以按照规定的权限和程序修改城市总体规划、县（市）人民政府所在地镇和其他镇总体规划：（一）所依据的城乡规划发生变更，并提出修改规划要求的；（二）因实施国家、省、市重大建设项目工程确需修改的；（三）因行政区划调整需要修改的；（四）经评估确需修改规划的；（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，城乡规划组织编制机关可以按照规定的权限和程序修改城市总体规划、县（市）人民政府所在地镇和其他镇总体规划：」
-/
def check_3b41a35a9a30_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3b41a35a9a30_28 (x1 x2 x3 x4 x5 : Bool) :
    check_3b41a35a9a30_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3b41a35a9a30_28, and_assoc]
example : (check_3b41a35a9a30_28 false false false false false, check_3b41a35a9a30_28 false false false false true, check_3b41a35a9a30_28 true false false false false) =
    (false, true, true) := by decide

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文
第四十一条　建设单位或者个人有下列行为之一的，由市城市管理行政执法部门或者县（市）人民政府责令限期拆除，可以并处建设工程造价百分之五十以上一倍以下的罚款：（一）未经批准进行临时建设的；（二）未按照批准内容进行临时建设的；（三）临时建筑物、构筑物超过批准期限不拆除的。
任一情形 · 「建设单位或者个人有下列行为之一的，由市城市管理行政执法部门或者县（市）人民政府责令限期拆除，可以并处建设工程造价百分之五十以上一倍以下的罚款：」
-/
def check_3b41a35a9a30_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3b41a35a9a30_41 (x1 x2 x3 : Bool) :
    check_3b41a35a9a30_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3b41a35a9a30_41, and_assoc]
example : (check_3b41a35a9a30_41 false false false, check_3b41a35a9a30_41 false false true, check_3b41a35a9a30_41 true false false) =
    (false, true, true) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第十四条　有下列情形之一的，应当按照相关规范和标准，配套建设再生水利用设施：
（一）新建、改建、扩建的污水处理厂；
（二）单体建筑面积两万平方米以上的新建公共建筑；
（三）建筑面积十万平方米以上的住宅小区；
（四）建筑面积三万平方米以上的机关、科研单位、大专院校和大型综合性文化、体育设施等社会事业设施；
（五）其他应当配套建设再生水利用设施的情形。
任一情形 · 「有下列情形之一的，应当按照相关规范和标准，配套建设再生水利用设施：」
-/
def check_f2d8f4d6441a_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f2d8f4d6441a_14 (x1 x2 x3 x4 x5 : Bool) :
    check_f2d8f4d6441a_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f2d8f4d6441a_14, and_assoc]
example : (check_f2d8f4d6441a_14 false false false false false, check_f2d8f4d6441a_14 false false false false true, check_f2d8f4d6441a_14 true false false false false) =
    (false, true, true) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第十六条　在城市公共供水管网覆盖范围内，供水能力能够满足需要的，禁止新建除应急备用水源以外的其他自备水源。
已有自备水源有下列情形之一的，由市或者区、县（市）人民政府依法限期关闭：
（一）城市公共供水能够满足需要；
（二）自备水源位于城市地下水禁止取水区域或者超采区域；
（三）自备水源所在地因开采地下水过度导致地面出现沉降、塌陷。
任一情形 · 「已有自备水源有下列情形之一的，由市或者区、县（市）人民政府依法限期关闭：」
-/
def check_f2d8f4d6441a_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f2d8f4d6441a_16 (x1 x2 x3 : Bool) :
    check_f2d8f4d6441a_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f2d8f4d6441a_16, and_assoc]
example : (check_f2d8f4d6441a_16 false false false, check_f2d8f4d6441a_16 false false true, check_f2d8f4d6441a_16 true false false) =
    (false, true, true) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第二十七条　禁止下列妨害保障供水、安全供水的行为：
（一）在城市公共供水设施安全保护区内，挖坑取土、采沙，建造建筑物和构筑物，打桩或者顶进作业，埋设线杆，种植深根树木，倾倒垃圾，堆放杂物；
（二）故意损毁城市公共供水设施；
（三）占压、掩埋城市公共供水设施；
（四）将非供水管网与城市公共供水管网连接；
（五）在城市公共供水管网上擅自设泵；
（六）其他危害城市公共供水的行为。
禁止行为 · 「禁止下列妨害保障供水、安全供水的行为：」
-/
def check_f2d8f4d6441a_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f2d8f4d6441a_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f2d8f4d6441a_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f2d8f4d6441a_27, and_assoc]
example : (check_f2d8f4d6441a_27 false false false false false false, check_f2d8f4d6441a_27 false false false false false true, check_f2d8f4d6441a_27 true false false false false false) =
    (false, true, true) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第三十三条　用户应当按照城市公共供水单位查表周期缴纳水费，城市公共供水单位应当按期查验水表，收缴水费。
      用户逾期未缴水费的，城市公共供水单位应当向欠费用户发出缴费通知并送达到户。欠费用户收到催缴水费通知后，应当于收到通知之日起十五日内缴纳水费。欠费用户无正当理由仍未能按照时限缴纳水费的，应当按照合同约定依法承担违约责任。
非居民用户用水实行分类计费，按照实际用水性质和用水量缴纳水费。用水性质没有分类计量的，按照其中用水类别最高价计收水费。
日数余量 · 「十五日内」
-/
def check_f2d8f4d6441a_33 := remaining .day 15
theorem rule_f2d8f4d6441a_33 (used : Nat) :
    (∃ r : Int, check_f2d8f4d6441a_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f2d8f4d6441a_33 .day 14, check_f2d8f4d6441a_33 .day 15, check_f2d8f4d6441a_33 .day 16, check_f2d8f4d6441a_33 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第三十六条　禁止下列违法用水行为：
（一）擅自在城市公共供水管道上取水；
（二）擅自改变用水性质；
（三）采用更换、绕过、干扰、破坏水表等手段窃水；
（四）采用各种形式转供水；
（五）其他违法用水行为。
禁止行为 · 「禁止下列违法用水行为：」
-/
def check_f2d8f4d6441a_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f2d8f4d6441a_36 (x1 x2 x3 x4 x5 : Bool) :
    check_f2d8f4d6441a_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f2d8f4d6441a_36, and_assoc]
example : (check_f2d8f4d6441a_36 false false false false false, check_f2d8f4d6441a_36 false false false false true, check_f2d8f4d6441a_36 true false false false false) =
    (false, true, true) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第四十三条　在具备再生水使用条件的前提下，有下列情形之一的，应当优先使用再生水：
（一）钢铁、火电、化工、制浆造纸、印染等工业用水；
（二）城市绿化、道路清洗作业、消防等市政用水；
（三）生态景观、人工湿地等生态用水；
（四）建筑施工、工地降尘、车辆冲洗等用水；
（五）大型集中供热设施用水；
（六）其他应当优先使用再生水的情形。
任一情形 · 「在具备再生水使用条件的前提下，有下列情形之一的，应当优先使用再生水：」
-/
def check_f2d8f4d6441a_43 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f2d8f4d6441a_43 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f2d8f4d6441a_43 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f2d8f4d6441a_43, and_assoc]
example : (check_f2d8f4d6441a_43 false false false false false false, check_f2d8f4d6441a_43 false false false false false true, check_f2d8f4d6441a_43 true false false false false false) =
    (false, true, true) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第四十五条　违反本条例第十三条规定，新建、改建、扩建建设项目的节水设施，未与主体工程同时设计、同时施工、同时投入使用的，由市城市供水主管部门责令限期改正，逾期未改正的，处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f2d8f4d6441a_45 := inBand 5000000 10000000
theorem rule_f2d8f4d6441a_45 (fen : Nat) :
    check_f2d8f4d6441a_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f2d8f4d6441a_45 4999999, check_f2d8f4d6441a_45 5000000, check_f2d8f4d6441a_45 10000000, check_f2d8f4d6441a_45 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第四十六条　违反本条例第十四条规定，建设项目的配套再生水利用设施没有建成或者没有达到规定的要求，擅自投入使用的，由市城市供水主管部门责令停止使用，限期改正，并处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f2d8f4d6441a_46 := inBand 5000000 10000000
theorem rule_f2d8f4d6441a_46 (fen : Nat) :
    check_f2d8f4d6441a_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f2d8f4d6441a_46 4999999, check_f2d8f4d6441a_46 5000000, check_f2d8f4d6441a_46 10000000, check_f2d8f4d6441a_46 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第四十八条　违反本条例第十九条规定，企业事业单位在水污染事故发生后，未及时启动水污染事故应急方案，采取有关应急措施的，由生态环境主管部门责令改正；情节严重的，处以二万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_f2d8f4d6441a_48 := inBand 2000000 10000000
theorem rule_f2d8f4d6441a_48 (fen : Nat) :
    check_f2d8f4d6441a_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_f2d8f4d6441a_48 1999999, check_f2d8f4d6441a_48 2000000, check_f2d8f4d6441a_48 10000000, check_f2d8f4d6441a_48 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第四十九条　违反本条例第十八条、第二十四条规定，有下列行为之一的，由城市管理综合行政执法部门责令改正，并处以二千元以上二万元以下罚款；情节严重的，对负有直接责任的主管人员和其他直接责任人员，其所在单位或者上级机关可以给予处分：
（一）供水水质、水压不符合国家规定的标准；
（二）擅自停止供水；
（三）停水未履行通知义务；
（四）未能按照规定及时抢修供水设施故障；
（五）未能按照规定时限恢复供水；
（六）未能按照规定进行水质检测；
（七）未能按照规定定期清洗贮水池造成水质不符合国家标准；
（八）其他未履行法定义务的行为。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_f2d8f4d6441a_49 := inBand 200000 2000000
theorem rule_f2d8f4d6441a_49 (fen : Nat) :
    check_f2d8f4d6441a_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_f2d8f4d6441a_49 199999, check_f2d8f4d6441a_49 200000, check_f2d8f4d6441a_49 2000000, check_f2d8f4d6441a_49 2000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第五十条　违反本条例第二十一条规定，未取得卫生许可擅自供水的，由卫生健康主管部门责令改正，没收违法所得，并处以一万元以上三万元以下罚款；情节严重的，并处以三万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_f2d8f4d6441a_50 := inBand 1000000 3000000
theorem rule_f2d8f4d6441a_50 (fen : Nat) :
    check_f2d8f4d6441a_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f2d8f4d6441a_50 999999, check_f2d8f4d6441a_50 1000000, check_f2d8f4d6441a_50 3000000, check_f2d8f4d6441a_50 3000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第五十一条　违反本条例第二十六条第二款规定，在城市公共供水管道保护范围内从事爆破、打井、采石、取土等活动的，由市城市供水主管部门责令停止违法行为，采取补救措施，处以一万元以上五万元以下罚款；违反治安管理处罚法的，由公安机关依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f2d8f4d6441a_51 := inBand 1000000 5000000
theorem rule_f2d8f4d6441a_51 (fen : Nat) :
    check_f2d8f4d6441a_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f2d8f4d6441a_51 999999, check_f2d8f4d6441a_51 1000000, check_f2d8f4d6441a_51 5000000, check_f2d8f4d6441a_51 5000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第五十二条　违反本条例第二十七条第一项、第三项、第五项规定，有下列行为之一的，由城市管理综合行政执法部门责令限期改正，并处以五千元以上五万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）在城市公共供水设施安全保护区内挖坑取土、采沙，修建建筑物和构筑物，打桩或者顶进作业，埋设线杆，种植深根树木，倾倒垃圾，堆放杂物；
（二）占压、掩埋城市公共供水设施；
（三）在城市公共供水管网上擅自设泵。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_f2d8f4d6441a_52 := inBand 500000 5000000
theorem rule_f2d8f4d6441a_52 (fen : Nat) :
    check_f2d8f4d6441a_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f2d8f4d6441a_52 499999, check_f2d8f4d6441a_52 500000, check_f2d8f4d6441a_52 5000000, check_f2d8f4d6441a_52 5000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第五十三条　违反本条例第二十七条第二项、第四项和第二十八条规定，有下列行为之一的，除赔偿损失外，由城市管理综合行政执法部门责令限期改正，并处以一万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任：
（一)故意损毁城市公共供水设施；
（二）将非供水管网与城市公共供水管网连接；
（三）擅自改建、拆除或者迁移城市公共供水设施。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f2d8f4d6441a_53 := inBand 1000000 5000000
theorem rule_f2d8f4d6441a_53 (fen : Nat) :
    check_f2d8f4d6441a_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f2d8f4d6441a_53 999999, check_f2d8f4d6441a_53 1000000, check_f2d8f4d6441a_53 5000000, check_f2d8f4d6441a_53 5000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第五十四条　违反本条例第三十六条规定，有下列行为之一的，除补交水费外，由城市管理综合行政执法部门责令限期改正，逾期未改正的，处以五千元以上五万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）擅自在城市公共供水管道上取水；
（二）擅自改变用水性质；
（三）采用更换、绕过、干扰、破坏水表等手段窃水；
（四）采用各种形式转供水。
有前款所列行为之一，情节严重的，可以按照国家规定的程序停止供水。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_f2d8f4d6441a_54 := inBand 500000 5000000
theorem rule_f2d8f4d6441a_54 (fen : Nat) :
    check_f2d8f4d6441a_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f2d8f4d6441a_54 499999, check_f2d8f4d6441a_54 500000, check_f2d8f4d6441a_54 5000000, check_f2d8f4d6441a_54 5000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第五十五条　违反本条例第四十一条规定，未按照规定进行水量平衡测试的，由市城市供水主管部门责令限期改正；逾期未改正的，处以五万元以上二十万元以下罚款。
计划用水单位或者城市公共供水单位未按照规定报送供、用水资料的，由市城市供水主管部门责令限期改正；逾期未改正的，处以一万元以上三万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_f2d8f4d6441a_55 := inBand 5000000 20000000
theorem rule_f2d8f4d6441a_55 (fen : Nat) :
    check_f2d8f4d6441a_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_f2d8f4d6441a_55 4999999, check_f2d8f4d6441a_55 5000000, check_f2d8f4d6441a_55 20000000, check_f2d8f4d6441a_55 20000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第五十六条　违反本条例第四十三条规定，在具备再生水使用条件的前提下，未优先使用再生水的，由市城市供水主管部门责令限期改正，并处以五万元以上十万元以下罚款；逾期未改正的，处以十万元以上五十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f2d8f4d6441a_56 := inBand 5000000 10000000
theorem rule_f2d8f4d6441a_56 (fen : Nat) :
    check_f2d8f4d6441a_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f2d8f4d6441a_56 4999999, check_f2d8f4d6441a_56 5000000, check_f2d8f4d6441a_56 10000000, check_f2d8f4d6441a_56 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第五十七条　违反本条例第四十四条规定，城市供水单位发现漏损或者接到报告后未及时抢修的，由市城市供水主管部门责令改正，并处以二万元以上五万元以下罚款；情节严重的，报经市人民政府批准，可以责令停业整顿。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_f2d8f4d6441a_57 := inBand 2000000 5000000
theorem rule_f2d8f4d6441a_57 (fen : Nat) :
    check_f2d8f4d6441a_57 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_f2d8f4d6441a_57 1999999, check_f2d8f4d6441a_57 2000000, check_f2d8f4d6441a_57 5000000, check_f2d8f4d6441a_57 5000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第五十九条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_f2d8f4d6441a_59 := reached 20191001
theorem rule_f2d8f4d6441a_59 (d : Nat) (h : check_f2d8f4d6441a_59 d) (later : Nat) (le : d ≤ later) :
    check_f2d8f4d6441a_59 later := reached_later h le
example : ¬ check_f2d8f4d6441a_59 20190930 ∧ check_f2d8f4d6441a_59 20191001 := by
  unfold check_f2d8f4d6441a_59 reached
  decide

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文
第二十一条　申请从事公共汽车客运经营的，应当具备下列条件：
（一）依法注册的企业法人；
（二）有与线路经营规模相适应的运营车辆或者车辆购置资金、停车场、营业场所和运营资金；
（三）有与线路经营业务相适应的驾驶员、乘务员和调度员等从业人员；
（四）有健全的运营、安全管理等制度；
（五）法律、法规规定的其他条件。
全部条件 · 「申请从事公共汽车客运经营的，应当具备下列条件：」
-/
def check_d2495461dbe2_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_d2495461dbe2_21 (x1 x2 x3 x4 x5 : Bool) :
    check_d2495461dbe2_21 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_d2495461dbe2_21, and_assoc]
example : (check_d2495461dbe2_21 true true true true true, check_d2495461dbe2_21 true true true true false, check_d2495461dbe2_21 false true true true true) =
    (true, false, false) := by decide

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文
第三十六条　有下列情形之一的，经营者应当服从公共交通管理机构的统一调度，及时组织车辆、人员进行疏运：
（一）举行重大社会活动的；
（二）发生灾害、突发事件的；
（三）其他需要应急疏运的情形。
任一情形 · 「有下列情形之一的，经营者应当服从公共交通管理机构的统一调度，及时组织车辆、人员进行疏运：」
-/
def check_d2495461dbe2_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d2495461dbe2_36 (x1 x2 x3 : Bool) :
    check_d2495461dbe2_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d2495461dbe2_36, and_assoc]
example : (check_d2495461dbe2_36 false false false, check_d2495461dbe2_36 false false true, check_d2495461dbe2_36 true false false) =
    (false, true, true) := by decide

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文
第四十三条　违反本条例规定，经营者有下列行为之一的，由市或者区、县（市）公共交通管理机构责令改正，并处一千元以上三千元以下罚款：
（一）未按照规定养护、维修公共汽车客运设施，并确保其整洁、性能完好和正常运行的；
（二）未按照规定申请办理车辆营运证的；
（三）擅自变更线路走向、车站组织运营的；
（四）车容车貌不符合有关规定的；
（五）未按照规定设置运营标志标识、配备运营设施的；
（六）聘用不符合本条例规定的人员从事公共汽车客运服务的。
任一情形 · 「违反本条例规定，经营者有下列行为之一的，由市或者区、县（市）公共交通管理机构责令改正，并处一千元以上三千元以下罚款：」
-/
def check_d2495461dbe2_43 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d2495461dbe2_43 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d2495461dbe2_43 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d2495461dbe2_43, and_assoc]
example : (check_d2495461dbe2_43 false false false false false false, check_d2495461dbe2_43 false false false false false true, check_d2495461dbe2_43 true false false false false false) =
    (false, true, true) := by decide

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文
第四十四条　违反本条例规定，单位或者个人有下列行为之一的，由市或者区、县（市）公共交通管理机构责令改正，并处五百元以上三千元以下罚款，造成损失的，应当给予赔偿：
（一）损坏公共汽车客运设施的；
（二）擅自关闭、拆除公共汽车客运设施或者改变公共汽车客运设施用途的；
（三）遮盖、涂改、污损、毁坏或者擅自迁移、拆除公共汽车客运站牌的；
（四）其他影响公共汽车客运设施正常、安全使用的行为。
任一情形 · 「违反本条例规定，单位或者个人有下列行为之一的，由市或者区、县（市）公共交通管理机构责令改正，并处五百元以上三千元以下罚款，造成损失的，应当给予赔偿：」
-/
def check_d2495461dbe2_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d2495461dbe2_44 (x1 x2 x3 x4 : Bool) :
    check_d2495461dbe2_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d2495461dbe2_44, and_assoc]
example : (check_d2495461dbe2_44 false false false false, check_d2495461dbe2_44 false false false true, check_d2495461dbe2_44 true false false false) =
    (false, true, true) := by decide

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文
第四十五条　违反本条例规定，有下列行为之一的，由市或者区、县（市）公共交通管理机构责令停止经营；有违法所得的，没收违法所得，处违法所得二倍以上十倍以下罚款；没有违法所得或者违法所得不足二万元的，处三万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）未取得公共汽车客运线路经营权从事公共汽车客运经营的；
（二）公共汽车客运线路经营权被依法收回后继续经营的。
有前款第一项行为的，可以暂扣车辆。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_d2495461dbe2_45 := inBand 3000000 10000000
theorem rule_d2495461dbe2_45 (fen : Nat) :
    check_d2495461dbe2_45 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_d2495461dbe2_45 2999999, check_d2495461dbe2_45 3000000, check_d2495461dbe2_45 10000000, check_d2495461dbe2_45 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文
第三十六条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_bb6f50f8b131_36 := reached 20230101
theorem rule_bb6f50f8b131_36 (d : Nat) (h : check_bb6f50f8b131_36 d) (later : Nat) (le : d ≤ later) :
    check_bb6f50f8b131_36 later := reached_later h le
example : ¬ check_bb6f50f8b131_36 20221231 ∧ check_bb6f50f8b131_36 20230101 := by
  unfold check_bb6f50f8b131_36 reached
  decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文
第四十七条　禁止下列损害环境卫生设施的行为：
（一）在环境卫生设施上乱涂、乱贴、乱刻；
（二）依附环境卫生设施或者占用环境卫生作业场所搭建建筑物或者构筑物；
（三）在环境卫生设施上堆放各种物品；
（四）在环境卫生设施用地或者作业场所挖掘沙石、泥土；
（五）向环境卫生设施内排放腐蚀性物质、易燃易爆或者剧毒物质；
（六）在环境卫生设施内焚烧物品；
（七）其他损毁环境卫生设施的行为。
禁止行为 · 「禁止下列损害环境卫生设施的行为：」
-/
def check_2f130a0cf90e_47 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2f130a0cf90e_47 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2f130a0cf90e_47 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2f130a0cf90e_47, and_assoc]
example : (check_2f130a0cf90e_47 false false false false false false false, check_2f130a0cf90e_47 false false false false false false true, check_2f130a0cf90e_47 true false false false false false false) =
    (false, true, true) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文
第四十八条　违反本条例第四条规定，管理责任人不履行其责任区内市容环境卫生维护和保洁责任的，由行政执法部门予以警告，责令改正，并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_2f130a0cf90e_48 := inBand 20000 100000
theorem rule_2f130a0cf90e_48 (fen : Nat) :
    check_2f130a0cf90e_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_2f130a0cf90e_48 19999, check_2f130a0cf90e_48 20000, check_2f130a0cf90e_48 100000, check_2f130a0cf90e_48 100001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文
第四十九条　违反本条例第十一条第一项、第二项规定，建筑物、构筑物及其附属设施不符合城市容貌标准的，由行政执法部门会同规划主管部门，责令有关单位或者个人限期改造或者拆除。逾期未改正或者未拆除的，经市或者区、县（市）人民政府批准，由行政执法部门会同规划主管部门组织强制拆除，并对非经营性行为的，处一百元以上一千元以下罚款；对经营性行为的，处一千元以上一万元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_2f130a0cf90e_49 := inBand 10000 100000
theorem rule_2f130a0cf90e_49 (fen : Nat) :
    check_2f130a0cf90e_49 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_2f130a0cf90e_49 9999, check_2f130a0cf90e_49 10000, check_2f130a0cf90e_49 100000, check_2f130a0cf90e_49 100001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文
第五十条　违反本条例第十一条第三项规定，在建筑物顶部堆放杂物、搭棚设架，主要街路两侧和重点地区的建筑物的顶部、阳台外、窗外设置不符合容貌景观标准的设施，吊挂、晾晒和摆放物品，平台、阳台内堆放的物品超过护栏的高度，并未保持整洁的，由行政执法部门责令限期改正；逾期不改正的，处五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_2f130a0cf90e_50 := inBand 5000 10000
theorem rule_2f130a0cf90e_50 (fen : Nat) :
    check_2f130a0cf90e_50 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_2f130a0cf90e_50 4999, check_2f130a0cf90e_50 5000, check_2f130a0cf90e_50 10000, check_2f130a0cf90e_50 10001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文
第五十二条　违反本条例第十四条规定，在道路及其他公共场所设置公安、交通、路灯、民政、环保、电力、邮政、通信等公共设施，设施的所有权人或者维护单位未及时对公共设施进行维修、更换、清洗或者补设，未保持各类设施完好、整洁、美观的，由行政执法部门责令限期改正；逾期未改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_2f130a0cf90e_52 := inBand 50000 500000
theorem rule_2f130a0cf90e_52 (fen : Nat) :
    check_2f130a0cf90e_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_2f130a0cf90e_52 49999, check_2f130a0cf90e_52 50000, check_2f130a0cf90e_52 500000, check_2f130a0cf90e_52 500001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文
第五十三条　违反本条例第十五条规定，擅自占用城市广场、过街天桥、地下通道及其他公共场地设置集贸市场、进行生产加工、堆放物料、摆摊设点、搭建棚厦或者台阶等设施，临街商业、饮食业等行业的经营者超出门、窗进行店外经营或者摆放杂物的，由行政执法部门责令改正，并处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_2f130a0cf90e_53 := inBand 10000 100000
theorem rule_2f130a0cf90e_53 (fen : Nat) :
    check_2f130a0cf90e_53 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_2f130a0cf90e_53 9999, check_2f130a0cf90e_53 10000, check_2f130a0cf90e_53 100000, check_2f130a0cf90e_53 100001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文
第五十六条　违反本条例第二十二条第三项规定，设置牌匾、电子滚动显示屏、标识等设施不符合城市容貌标准的，由行政执法部门责令限期改正或者拆除；逾期未改正或者未拆除的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_2f130a0cf90e_56 := inBand 100000 1000000
theorem rule_2f130a0cf90e_56 (fen : Nat) :
    check_2f130a0cf90e_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2f130a0cf90e_56 99999, check_2f130a0cf90e_56 100000, check_2f130a0cf90e_56 1000000, check_2f130a0cf90e_56 1000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文
第五十七条　违反本条例第二十二条第四项规定，设置的橱窗广告、牌匾、标识不牢固安全、不整洁美观，图案、文字、灯光显示不全或者破损、污浊、腐蚀、陈旧未及时维修或者更换的，由行政执法部门责令改正；逾期不改正的，强制拆除，并处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_2f130a0cf90e_57 := inBand 50000 100000
theorem rule_2f130a0cf90e_57 (fen : Nat) :
    check_2f130a0cf90e_57 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_2f130a0cf90e_57 49999, check_2f130a0cf90e_57 50000, check_2f130a0cf90e_57 100000, check_2f130a0cf90e_57 100001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文
第五十八条　违反本条例第二十四条第一款规定，未经批准擅自在公共场所、公共设施、建筑物、构筑物上设置标语、宣传品的，由行政执法部门责令改正，并处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_2f130a0cf90e_58 := inBand 50000 100000
theorem rule_2f130a0cf90e_58 (fen : Nat) :
    check_2f130a0cf90e_58 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_2f130a0cf90e_58 49999, check_2f130a0cf90e_58 50000, check_2f130a0cf90e_58 100000, check_2f130a0cf90e_58 100001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文
第五十九条　违反本条例第二十四条第二款规定，擅自在公共场所散发、悬挂宣传品和广告，在建筑物、构筑物、公共设施等处刻画、涂写、喷涂宣传品和广告的，由行政执法部门责令改正，并处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_2f130a0cf90e_59 := inBand 10000 100000
theorem rule_2f130a0cf90e_59 (fen : Nat) :
    check_2f130a0cf90e_59 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_2f130a0cf90e_59 9999, check_2f130a0cf90e_59 10000, check_2f130a0cf90e_59 100000, check_2f130a0cf90e_59 100001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文
第六十条　违反本条例第三十一条规定，未经批准擅自从事城市生活垃圾经营性清扫、收集、运输活动的，由行政执法部门责令停止违法行为，并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_2f130a0cf90e_60 := inBand 1000000 3000000
theorem rule_2f130a0cf90e_60 (fen : Nat) :
    check_2f130a0cf90e_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_2f130a0cf90e_60 999999, check_2f130a0cf90e_60 1000000, check_2f130a0cf90e_60 3000000, check_2f130a0cf90e_60 3000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文
第六十一条　违反本条例第三十三条规定，从事车辆清洗和维修的单位或者个人，未采取措施导致废油、废液等影响周围环境或者占用道路进行经营的，由行政执法部门责令改正，并处五十元以上三百元以下罚款；情节严重的，处三百元以上三千元以下罚款。
罚款区间 · 「五十元以上三百元以下罚款」
-/
def check_2f130a0cf90e_61 := inBand 5000 30000
theorem rule_2f130a0cf90e_61 (fen : Nat) :
    check_2f130a0cf90e_61 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (check_2f130a0cf90e_61 4999, check_2f130a0cf90e_61 5000, check_2f130a0cf90e_61 30000, check_2f130a0cf90e_61 30001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文
第六十四条　违反本条例第四十一条规定，擅自设立垃圾处理厂（场）、弃置场的，由行政执法部门责令停止违法行为，并处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_2f130a0cf90e_64 := inBand 500000 1000000
theorem rule_2f130a0cf90e_64 (fen : Nat) :
    check_2f130a0cf90e_64 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_2f130a0cf90e_64 499999, check_2f130a0cf90e_64 500000, check_2f130a0cf90e_64 1000000, check_2f130a0cf90e_64 1000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文
第六十五条　违反本条例第四十七条规定，在环境卫生设施上乱涂、乱贴、乱刻；依附环境卫生设施或者占用环境卫生作业场所搭建建筑物或者构筑物；在环境卫生设施上堆放各种物品；在环境卫生设施用地或者作业场所挖掘沙石、泥土；向环境卫生设施内排放腐蚀性物质、易燃易爆或者剧毒物质；在环境卫生设施内焚烧物品的，由行政执法部门给予警告，责令恢复原状，并对非经营性行为，处一千元以下罚款；对经营性行为，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_2f130a0cf90e_65 := inBand 500000 3000000
theorem rule_2f130a0cf90e_65 (fen : Nat) :
    check_2f130a0cf90e_65 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_2f130a0cf90e_65 499999, check_2f130a0cf90e_65 500000, check_2f130a0cf90e_65 3000000, check_2f130a0cf90e_65 3000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文
第三十七条　单位或者个人有下列行为之一，由市或者区、县（市）档案主管部门、有关机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）丢失属于国家所有的城建档案；
（二）擅自提供、抄录、复制、公布属于国家所有的城建档案；
（三）买卖或者非法转让属于国家所有的城建档案；
（四）篡改、损毁、伪造或者擅自销毁城建档案；
（五）将城建档案出卖、赠送给外国人或者外国组织；
（六）法律、法规规定的其他行为。
任一情形 · 「单位或者个人有下列行为之一，由市或者区、县（市）档案主管部门、有关机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_0567c9cbefc0_37 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0567c9cbefc0_37 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0567c9cbefc0_37 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0567c9cbefc0_37, and_assoc]
example : (check_0567c9cbefc0_37 false false false false false false, check_0567c9cbefc0_37 false false false false false true, check_0567c9cbefc0_37 true false false false false false) =
    (false, true, true) := by decide

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文
第四十二条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_0567c9cbefc0_42 := reached 20220101
theorem rule_0567c9cbefc0_42 (d : Nat) (h : check_0567c9cbefc0_42 d) (later : Nat) (le : d ≤ later) :
    check_0567c9cbefc0_42 later := reached_later h le
example : ¬ check_0567c9cbefc0_42 20211231 ∧ check_0567c9cbefc0_42 20220101 := by
  unfold check_0567c9cbefc0_42 reached
  decide

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文
第六条　有下列情形之一的房屋不得出租：（一）共有房屋未经共有人书面同意的；（二）属于违法建筑的；（三）不符合安全标准的；（四）司法机关和行政机关依法裁定、决定查封或者以其他形式限制房地权利的；（五）法律、法规规定不得出租的其他情形。
任一情形 · 「有下列情形之一的房屋不得出租：」
-/
def check_60221131462e_6 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_60221131462e_6 (x1 x2 x3 x4 x5 : Bool) :
    check_60221131462e_6 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_60221131462e_6, and_assoc]
example : (check_60221131462e_6 false false false false false, check_60221131462e_6 false false false false true, check_60221131462e_6 true false false false false) =
    (false, true, true) := by decide

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文
第十四条　有下列情形之一的，城市房屋租赁行政主管部门应当注销房屋租赁登记备案证明，并书面告知当事人：（一）申报材料不实的；（二）房屋灭失的；（三）城市房屋租赁行政主管部门工作失误，造成登记备案错误的。
任一情形 · 「有下列情形之一的，城市房屋租赁行政主管部门应当注销房屋租赁登记备案证明，并书面告知当事人：」
-/
def check_60221131462e_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_60221131462e_14 (x1 x2 x3 : Bool) :
    check_60221131462e_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_60221131462e_14, and_assoc]
example : (check_60221131462e_14 false false false, check_60221131462e_14 false false true, check_60221131462e_14 true false false) =
    (false, true, true) := by decide

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文
第二十四条　违反本条例第十三条、第十五条规定，有下列行为之一的，由公安机关按照《中华人民共和国治安管理处罚法》的规定给予处罚：（一）伪造、涂改房屋租赁登记备案证明的；（二）出租人将房屋出租给无身份证件的人居住的；（三）出租人明知承租人利用出租房屋进行违法犯罪活动，不向公安机关报告的。
任一情形 · 「违反本条例第十三条、第十五条规定，有下列行为之一的，由公安机关按照《中华人民共和国治安管理处罚法》的规定给予处罚：」
-/
def check_60221131462e_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_60221131462e_24 (x1 x2 x3 : Bool) :
    check_60221131462e_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_60221131462e_24, and_assoc]
example : (check_60221131462e_24 false false false, check_60221131462e_24 false false true, check_60221131462e_24 true false false) =
    (false, true, true) := by decide

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文
第十八条　排水户必须按照《排水许可证》规定的内容排放污水。需要变更排水许可内容的，排水户应当按照本条例规定，向市城市建设管理部门重新申请办理《排水许可证》；因紧急情况确需延缓申请办理的，必须向市城市建设管理部门报告，并在7个工作日内申请办理《排水许可证》。
工作日数余量 · 「7个工作日内」
-/
def check_e391dbe112de_18 := remaining .workday 7
theorem rule_e391dbe112de_18 (used : Nat) :
    (∃ r : Int, check_e391dbe112de_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_e391dbe112de_18 .workday 6, check_e391dbe112de_18 .workday 7, check_e391dbe112de_18 .workday 8, check_e391dbe112de_18 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文
第三十一条　任何单位和个人在城市排水设施保护用地范围内，不得有下列行为：（一）爆破、挖坑（洞）、开沟、打桩、打井、采沙取土、滥垦滥种、截流取水、修建建（构）筑物、设置广告或者堆放物料、杂物等；（二）违反规划敷设管道；（三）设闸、立坝截水；（四）其他危及排水设施的行为。
禁止行为 · 「任何单位和个人在城市排水设施保护用地范围内，不得有下列行为：」
-/
def check_e391dbe112de_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e391dbe112de_31 (x1 x2 x3 x4 : Bool) :
    check_e391dbe112de_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e391dbe112de_31, and_assoc]
example : (check_e391dbe112de_31 false false false false, check_e391dbe112de_31 false false false true, check_e391dbe112de_31 true false false false) =
    (false, true, true) := by decide

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文
第三十四条　违反本条例第十一条第一款规定，新建或者改建的排水管道，在接入城市公共排水设施前，排水户未按照有关规定设置符合标准的沉淀井、隔油池、化粪池等设施的，按照管理权限，由市或者区城市建设管理部门责令其限期整改，并每处处以5000元以上1万元以下罚款；逾期未整改的，停止其使用城市公共排水设施。违反第二款规定，在实行雨水、污水分流的地域，雨水管道和污水管道混接的，按照管理权限，由市或者区城市建设管理部门责令建设单位限期整改，并每处处以1万元以上3万元以下罚款；逾期未整改的，停止其使用城市公共排水设施。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_e391dbe112de_34 := inBand 500000 1000000
theorem rule_e391dbe112de_34 (fen : Nat) :
    check_e391dbe112de_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_e391dbe112de_34 499999, check_e391dbe112de_34 500000, check_e391dbe112de_34 1000000, check_e391dbe112de_34 1000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文
第三十六条　违反本条例第十四条规定，排水户未取得《排水许可证》，直接或者间接向城市排水设施排水的和违反本条例第十八条第一款规定，排水户未按照《排水许可证》规定的内容排放污水的，由市城市建设管理部门责令其限期整改，并处以1万元以上3万元以下罚款；逾期未整改的，停止其使用城市排水设施。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_e391dbe112de_36 := inBand 1000000 3000000
theorem rule_e391dbe112de_36 (fen : Nat) :
    check_e391dbe112de_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e391dbe112de_36 999999, check_e391dbe112de_36 1000000, check_e391dbe112de_36 3000000, check_e391dbe112de_36 3000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文
第三十八条　违反本条例第二十三条、第二十四条、第二十五条、第二十六规定，维护单位对排水设施不履行维修养护责任，造成排水设施不能正常运行的，由市城市建设管理部门责令改正；拒不改正的，处以5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_e391dbe112de_38 := inBand 500000 2000000
theorem rule_e391dbe112de_38 (fen : Nat) :
    check_e391dbe112de_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e391dbe112de_38 499999, check_e391dbe112de_38 500000, check_e391dbe112de_38 2000000, check_e391dbe112de_38 2000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文
第三十九条　违反本条例第二十九条规定，单位和个人有所列损害城市排水设施行为之一的，按照管理权限，由市或者区城市建设管理部门给予警告，责令限期改正，并可处以1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_e391dbe112de_39 := inBand 1000000 3000000
theorem rule_e391dbe112de_39 (fen : Nat) :
    check_e391dbe112de_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e391dbe112de_39 999999, check_e391dbe112de_39 1000000, check_e391dbe112de_39 3000000, check_e391dbe112de_39 3000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文
第四十条　违反本条例第三十一条规定，单位和个人在城市排水设施保护用地范围内，有所列行为之一的，按照管理权限，由市或者区城市建设管理部门给予警告，责令限期改正，并可处以1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_e391dbe112de_40 := inBand 1000000 3000000
theorem rule_e391dbe112de_40 (fen : Nat) :
    check_e391dbe112de_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e391dbe112de_40 999999, check_e391dbe112de_40 1000000, check_e391dbe112de_40 3000000, check_e391dbe112de_40 3000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文
第四十五条　本条例自2007年9月10日起施行。
施行日 · 「本条例自2007年9月10日起施行。」
-/
def check_e391dbe112de_45 := reached 20070910
theorem rule_e391dbe112de_45 (d : Nat) (h : check_e391dbe112de_45 d) (later : Nat) (le : d ≤ later) :
    check_e391dbe112de_45 later := reached_later h le
example : ¬ check_e391dbe112de_45 20070909 ∧ check_e391dbe112de_45 20070910 := by
  unfold check_e391dbe112de_45 reached
  decide

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文
第四十条　违反本条例第二十三条规定，开办经营性停车场取得证照后未向公安机关交通管理部门备案的，或者办理变更登记事项、注销登记后，未向公安机关交通管理部门备案的，由公安机关交通管理部门责令限期改正。逾期不改正的，处以五千元以上二万元以下罚款。
未依法取得营业执照从事经营性停车场活动的，由工商行政管理部门会同公安机关交通管理部门予以查处。妨害查处部门查处无照经营，构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_2429ea763ce3_40 := inBand 500000 2000000
theorem rule_2429ea763ce3_40 (fen : Nat) :
    check_2429ea763ce3_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_2429ea763ce3_40 499999, check_2429ea763ce3_40 500000, check_2429ea763ce3_40 2000000, check_2429ea763ce3_40 2000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文
第四十一条　违反本条例第二十四条第二、三、五项规定的，由公安机关交通管理部门责令整改，逾期未整改的由公安机关交通管理部门处以五百元以上一千元以下罚款；违反第一、四项规定的，未明示相关信息或者未按标准收取停车费的由价格主管部门予以处罚，不出具停车收费票据的，由税务部门予以处罚；违反第六项规定的，由公安机关交通管理部门处以五千元以上二万元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_2429ea763ce3_41 := inBand 50000 100000
theorem rule_2429ea763ce3_41 (fen : Nat) :
    check_2429ea763ce3_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_2429ea763ce3_41 49999, check_2429ea763ce3_41 50000, check_2429ea763ce3_41 100000, check_2429ea763ce3_41 100001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文
第四十二条　违反本条例第二十五条规定的，经营性停车场的经营者未将停车信息对接到全市统一的停车智能管理信息系统的，由公安机关交通管理部门责令限期整改，逾期未整改的处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_2429ea763ce3_42 := inBand 500000 1000000
theorem rule_2429ea763ce3_42 (fen : Nat) :
    check_2429ea763ce3_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_2429ea763ce3_42 499999, check_2429ea763ce3_42 500000, check_2429ea763ce3_42 1000000, check_2429ea763ce3_42 1000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文
第四十九条　本条例自2019年5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_2429ea763ce3_49 := reached 20190501
theorem rule_2429ea763ce3_49 (d : Nat) (h : check_2429ea763ce3_49 d) (later : Nat) (le : d ≤ later) :
    check_2429ea763ce3_49 later := reached_later h le
example : ¬ check_2429ea763ce3_49 20190430 ∧ check_2429ea763ce3_49 20190501 := by
  unfold check_2429ea763ce3_49 reached
  decide

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文
第三十八条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_d4a0d6f40023_38 := reached 20221101
theorem rule_d4a0d6f40023_38 (d : Nat) (h : check_d4a0d6f40023_38 d) (later : Nat) (le : d ≤ later) :
    check_d4a0d6f40023_38 later := reached_later h le
example : ¬ check_d4a0d6f40023_38 20221031 ∧ check_d4a0d6f40023_38 20221101 := by
  unfold check_d4a0d6f40023_38 reached
  decide

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文
第三十五条　禁止下列损害城市绿化的行为：
（一）在树木上刻划、张贴或者悬挂物品；
（二）在施工等作业时借用树木作为支撑物或者固定物；
（三）剥损树皮、树干、挖根或者随意摘采果实、种子以及损毁花草；
（四）向树木旁或者绿地内排放、堆放污物垃圾、含有融雪剂的残雪，以及喷撒、倾倒或者排放有害污水、污油、融雪剂等影响植物生长的物质；
（五）在绿地内擅自设置广告牌，搭建建筑物、构筑物或者停放车辆；
（六）在绿地内采石、挖砂、取土、建坟、用火或者擅自种植农作物；
（七）损坏绿化设施；
（八）其他损害绿化的行为。
禁止行为 · 「禁止下列损害城市绿化的行为：」
-/
def check_a1efe5e31b9a_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_a1efe5e31b9a_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_a1efe5e31b9a_35 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_a1efe5e31b9a_35, and_assoc]
example : (check_a1efe5e31b9a_35 false false false false false false false false, check_a1efe5e31b9a_35 false false false false false false false true, check_a1efe5e31b9a_35 true false false false false false false false) =
    (false, true, true) := by decide

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文
第四十七条　违反本条例第三十五条规定，有下列行为之一的，由市或者区、县（市）城市绿化主管部门责令停止违法行为、恢复原状，并可以按照下列规定处以罚款；造成损失的，应当依法承担赔偿责任：
（一）在树木上刻划、张贴或者悬挂物品，以及剥损树皮、树干、挖根或者随意摘采果实、种子、损毁花草的，处一百元以上五百元以下罚款；
（二）在施工等作业时借用树木作为支撑物或者固定物的，处五百元以上一千元以下罚款；
（三）向树木旁或者绿地内排放、堆放污物垃圾、含有融雪剂的残雪，以及喷撒、倾倒或者排放有害污水、污油、融雪剂等影响植物生长物质的，处一千元以上二千元以下罚款；
（四）在绿地内擅自设置广告牌或者搭建建筑物、构筑物，以及采石、挖砂、取土、建坟、用火或者擅自种植农作物的，处二千元以上五千元以下罚款；
（五）损坏绿化设施的，处该设施价值三倍的罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_a1efe5e31b9a_47 := inBand 10000 50000
theorem rule_a1efe5e31b9a_47 (fen : Nat) :
    check_a1efe5e31b9a_47 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_a1efe5e31b9a_47 9999, check_a1efe5e31b9a_47 10000, check_a1efe5e31b9a_47 50000, check_a1efe5e31b9a_47 50001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文
第十六条　城市道路工程竣工后，施工单位应当及时向建设单位提交工程竣工报告。建设单位收到竣工报告后，应当及时组织设计、施工、工程监理、市政工程质量监督、市政设施行政主管部门进行竣工验收。工程验收相关部门应当按时进行验收。
道路工程建设单位，须于工程竣工验收七个工作日前将验收时间、地点及相关资料等，书面通知相关工程质量监督机构。
自工程竣工验收合格之日起十五日内，建设单位应当将竣工验收报告和规划验收合格证及相关部门出具的认可文件、资料报市政设施行政主管部门和有关部门备案。
未经验收或验收不合格的工程不得交付使用。
日数余量 · 「自工程竣工验收合格之日起十五日内」
-/
def check_986a460e49dd_16 := remaining .day 15
theorem rule_986a460e49dd_16 (used : Nat) :
    (∃ r : Int, check_986a460e49dd_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_986a460e49dd_16 .day 14, check_986a460e49dd_16 .day 15, check_986a460e49dd_16 .day 16, check_986a460e49dd_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文
第二十五条　城市道路的养护、维修工程应当按照规定的期限修复竣工。施工现场应当明示施工期限、设置明显安全警示标志和防围设施，确保过往车辆、行人安全。竣工后二日内应当做到料净场清。
市政设施行政主管部门对已经回填的道路挖掘工程，应当在七日内恢复路面。
日数余量 · 「二日内」
-/
def check_986a460e49dd_25 := remaining .day 2
theorem rule_986a460e49dd_25 (used : Nat) :
    (∃ r : Int, check_986a460e49dd_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_986a460e49dd_25 .day 1, check_986a460e49dd_25 .day 2, check_986a460e49dd_25 .day 3, check_986a460e49dd_25 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文
第二十七条　城市道路范围内禁止下列行为：
（一）擅自占用或者挖掘城市道路；
（二）履带车、铁轮车或者超重、超高、超长车辆擅自在城市道路上行驶；
（三）机动车在桥梁或者非指定城市道路上试刹车；
（四）擅自在城市道路上搭、扩建建筑物、构筑物；
（五）在桥梁上架设压力4公斤／平方厘米（0.4兆帕）以上的煤气管道、10千伏以上的高压电力线和其它易燃易爆管线；
（六）擅自在桥梁或者路灯设施上设置广告牌或者其他挂浮物；
（七）利用桥梁进行牵引、起重、吊装等作业；
（八）在桥梁安全保护区域内堆放易燃易爆物品，挖沙、取土、爆破等；
（九）加工、维修、冲洗车辆等各种作业；
（十）排放垃圾、残土或者其它残渣废液腐蚀物；
（十一）损坏、侵占井盖、井箅等附属设施；
（十二）其他损害、侵占城市道路的行为。
禁止行为 · 「城市道路范围内禁止下列行为：」
-/
def check_986a460e49dd_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_986a460e49dd_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_986a460e49dd_27 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_986a460e49dd_27, and_assoc]
example : (check_986a460e49dd_27 false false false false false false false false false false false false, check_986a460e49dd_27 false false false false false false false false false false false true, check_986a460e49dd_27 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文
第三十八条　违反本条例第十四条规定，未按照资质等级承担相应的城市道路设计、施工任务的，未按照城市道路设计、施工技术规范设计、施工的，由市政设施行政主管部门责令停止设计施工，限期改正，可以并处三千元以上三万元以下的罚款。已经取得设计、施工资格证书，情节严重的，提请原发证机关吊销其设计、施工资格证书。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_986a460e49dd_38 := inBand 300000 3000000
theorem rule_986a460e49dd_38 (fen : Nat) :
    check_986a460e49dd_38 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_986a460e49dd_38 299999, check_986a460e49dd_38 300000, check_986a460e49dd_38 3000000, check_986a460e49dd_38 3000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文
第四十条　违反本条例第二十四条、第二十五条、第二十九条、第三十一条、第三十三条规定，有下列行为之一的，由市政设施行政主管部门或者其它有关部门责令限期改正，可以并处二千元以上二万元以下罚款；造成损失的，应当依法承担赔偿责任：
（一）未对设在城市道路上的各种管线、杆线的检查井、箱盖、井盖、井箅及其它附属设施的缺损及时补缺修复的；
（二）未在城市道路施工现场设置明显标志和安全防围设施的；
（三）占用城市道路期满或者挖掘城市道路后，不及时清理现场的；
（四）依附于城市道路建设各种管线、杆线等设施，不按照规定办理批准手续的；
（五）未按照批准的位置、面积、期限占用或者挖掘城市道路，或者变更占用、挖掘城市道路审批事项，未提前办理变更审批手续的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_986a460e49dd_40 := inBand 200000 2000000
theorem rule_986a460e49dd_40 (fen : Nat) :
    check_986a460e49dd_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_986a460e49dd_40 199999, check_986a460e49dd_40 200000, check_986a460e49dd_40 2000000, check_986a460e49dd_40 2000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文
第四十一条　违反本条例第二十七条规定，损害城市道路及其附属设施或者影响城市道路以及附属设施使用功能的，由市政设施行政主管部门责令停止侵害行为，可以处以二百元以上二万元以下的罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「二百元以上二万元以下的罚款」
-/
def check_986a460e49dd_41 := inBand 20000 2000000
theorem rule_986a460e49dd_41 (fen : Nat) :
    check_986a460e49dd_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 1980000 :=
  offset_iff 20000 2000000 fen (by decide)
example : (check_986a460e49dd_41 19999, check_986a460e49dd_41 20000, check_986a460e49dd_41 2000000, check_986a460e49dd_41 2000001) =
    (false, true, true, false) := by decide

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文
第三十六条　本条例自2018年12月1日起施行。
施行日 · 「本条例自2018年12月1日起施行。」
-/
def check_0126f2501054_36 := reached 20181201
theorem rule_0126f2501054_36 (d : Nat) (h : check_0126f2501054_36 d) (later : Nat) (le : d ≤ later) :
    check_0126f2501054_36 later := reached_later h le
example : ¬ check_0126f2501054_36 20181130 ∧ check_0126f2501054_36 20181201 := by
  unfold check_0126f2501054_36 reached
  decide

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文
第十七条　重点排污单位应当按照规定安装大气污染物排放自动监测设备，与市生态环境主管部门的自动监测监控系统联网，保证正常运行，并按照规定公开重点污染源在线监测数据。原始监测记录保存期限不得少于五年。
自动监测设备因故障不能正常运行的，重点排污单位应当在十二小时内向市生态环境主管部门报告，并在五个工作日内恢复正常运行。停运期间，重点排污单位应当采用人工监测等方式对大气污染物排放状况进行监测，并向市生态环境主管部门报送监测数据。
其他企业事业单位和生产经营者应当按照国家有关规定和监测规范自行或者委托有资质的监测机构开展监测工作。
工作日数余量 · 「五个工作日内」
-/
def check_98dd6e7f29af_17 := remaining .workday 5
theorem rule_98dd6e7f29af_17 (used : Nat) :
    (∃ r : Int, check_98dd6e7f29af_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_98dd6e7f29af_17 .workday 4, check_98dd6e7f29af_17 .workday 5, check_98dd6e7f29af_17 .workday 6, check_98dd6e7f29af_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文
第四十八条　违反本条例规定，在禁燃区内销售高污染燃料的，由市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上三倍以下的罚款；在禁燃区内燃用高污染燃料，或者在禁燃区内新建、扩建燃用高污染燃料设施的，由市或者区、县（市）生态环境主管部门没收燃用高污染燃料的设施，并处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_98dd6e7f29af_48 := inBand 2000000 20000000
theorem rule_98dd6e7f29af_48 (fen : Nat) :
    check_98dd6e7f29af_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_98dd6e7f29af_48 1999999, check_98dd6e7f29af_48 2000000, check_98dd6e7f29af_48 20000000, check_98dd6e7f29af_48 20000001) =
    (false, true, true, false) := by decide

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文
第五十一条　违反本条例规定，未采取密闭或者其他措施防止物料遗撒的，由城市管理行政执法主管部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，公安机关交通管理部门禁止车辆上路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_98dd6e7f29af_51 := inBand 200000 2000000
theorem rule_98dd6e7f29af_51 (fen : Nat) :
    check_98dd6e7f29af_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_98dd6e7f29af_51 199999, check_98dd6e7f29af_51 200000, check_98dd6e7f29af_51 2000000, check_98dd6e7f29af_51 2000001) =
    (false, true, true, false) := by decide

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文
第五十二条　违反本条例规定，在禁止焚烧的区域和时段，露天焚烧秸秆的，由市或者区、县（市）生态环境主管部门责令改正，并可以处五百元以上二千元以下的罚款；露天焚烧落叶等产生烟尘污染物质的，由城市管理行政执法主管部门责令改正，并可以处五百元以上二千元以下的罚款。
违反本条例规定，在人口集中地区和其他依法需要特殊保护的区域内，焚烧产生有毒有害烟尘和恶臭气体物质的，由城市管理行政执法主管部门或者市或者区、县（市）生态环境主管部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_98dd6e7f29af_52 := inBand 1000000 10000000
theorem rule_98dd6e7f29af_52 (fen : Nat) :
    check_98dd6e7f29af_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_98dd6e7f29af_52 999999, check_98dd6e7f29af_52 1000000, check_98dd6e7f29af_52 10000000, check_98dd6e7f29af_52 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文
第五十三条　违反本条例规定，在禁止时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由城市管理行政执法主管部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_98dd6e7f29af_53 := inBand 50000 500000
theorem rule_98dd6e7f29af_53 (fen : Nat) :
    check_98dd6e7f29af_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_98dd6e7f29af_53 49999, check_98dd6e7f29af_53 50000, check_98dd6e7f29af_53 500000, check_98dd6e7f29af_53 500001) =
    (false, true, true, false) := by decide

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文
第三十五条　负有安全生产监督管理职责的部门应当建立安全生产违法行为信息库，如实记录生产经营单位及其有关从业人员安全生产违法行为信息；对违法行为情节严重的生产经营单位及其有关从业人员，应当及时向社会公告，并通报行业主管部门、投资主管部门、自然资源主管部门、生态环境主管部门、证券监督管理机构以及有关金融机构。有关部门和机构应当对存在失信行为的生产经营单位及其有关从业人员采取加大执法检查频次、暂停项目审批、上调有关保险费率、行业或者职业禁入等联合惩戒措施，并向社会公示。
负有安全生产监督管理职责的部门应当加强对生产经营单位行政处罚信息的及时归集、共享、应用和公开，对生产经营单位作出处罚决定后七个工作日内在监督管理部门公示系统予以公开曝光，强化对违法失信生产经营单位及其有关从业人员的社会监督，提高全社会安全生产诚信水平。
工作日数余量 · 「七个工作日内」
-/
def check_0d54bd2d8dd6_35 := remaining .workday 7
theorem rule_0d54bd2d8dd6_35 (used : Nat) :
    (∃ r : Int, check_0d54bd2d8dd6_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_0d54bd2d8dd6_35 .workday 6, check_0d54bd2d8dd6_35 .workday 7, check_0d54bd2d8dd6_35 .workday 8, check_0d54bd2d8dd6_35 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文
第五十三条　违反本条例第四十六条规定，事故发生单位及其有关人员拒绝提供有关材料的，对事故发生单位处一百万元以上五百万元以下的罚款；对主要负责人、直接负责的主管人员和其他直接责任人员处上一年年收入百分之六十至百分之百的罚款；属于国家工作人员的，并依法给予处分；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一百万元以上五百万元以下的罚款」
-/
def check_0d54bd2d8dd6_53 := inBand 100000000 500000000
theorem rule_0d54bd2d8dd6_53 (fen : Nat) :
    check_0d54bd2d8dd6_53 fen = true ↔ 100000000 ≤ fen ∧ fen - 100000000 ≤ 400000000 :=
  offset_iff 100000000 500000000 fen (by decide)
example : (check_0d54bd2d8dd6_53 99999999, check_0d54bd2d8dd6_53 100000000, check_0d54bd2d8dd6_53 500000000, check_0d54bd2d8dd6_53 500000001) =
    (false, true, true, false) := by decide

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文
第五十六条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_0d54bd2d8dd6_56 := reached 20241001
theorem rule_0d54bd2d8dd6_56 (d : Nat) (h : check_0d54bd2d8dd6_56 d) (later : Nat) (le : d ≤ later) :
    check_0d54bd2d8dd6_56 later := reached_later h le
example : ¬ check_0d54bd2d8dd6_56 20240930 ∧ check_0d54bd2d8dd6_56 20241001 := by
  unfold check_0d54bd2d8dd6_56 reached
  decide

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文
第三十三条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_cc39fc899056_33 := reached 20191001
theorem rule_cc39fc899056_33 (d : Nat) (h : check_cc39fc899056_33 d) (later : Nat) (le : d ≤ later) :
    check_cc39fc899056_33 later := reached_later h le
example : ¬ check_cc39fc899056_33 20190930 ∧ check_cc39fc899056_33 20191001 := by
  unfold check_cc39fc899056_33 reached
  decide

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文
第二十条　未经工业热力经营单位同意，任何单位和个人不得有下列行为：（一）改变用热类别；（二）排放和取用工业热力设施内的热水或者蒸汽；（三）迁移、改动热力负荷控制装置；（四）其他影响供热系统正常运行和用热质量的行为。
禁止行为 · 「未经工业热力经营单位同意，任何单位和个人不得有下列行为：」
-/
def check_e37fe7aefd50_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e37fe7aefd50_20 (x1 x2 x3 x4 : Bool) :
    check_e37fe7aefd50_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e37fe7aefd50_20, and_assoc]
example : (check_e37fe7aefd50_20 false false false false, check_e37fe7aefd50_20 false false false true, check_e37fe7aefd50_20 true false false false) =
    (false, true, true) := by decide

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文
第二十五条　工业热力经营单位违反本条例第十五条、第十六条规定，未取得工业供热许可证从事供热经营或者转让工业供热许可证的，由市工业热力管理机构处以三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_e37fe7aefd50_25 := inBand 3000000 10000000
theorem rule_e37fe7aefd50_25 (fen : Nat) :
    check_e37fe7aefd50_25 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_e37fe7aefd50_25 2999999, check_e37fe7aefd50_25 3000000, check_e37fe7aefd50_25 10000000, check_e37fe7aefd50_25 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文
第二十六条　工业热力使用单位违反本条例第二十条规定，有下列行为之一的，由市工业热力管理机构责令限期改正，对情节严重或者拒绝改正的单位可以中止供热，并处以三万元以上五万元以下的罚款：（一）改变用热类别；（二）排放和取用工业热力设施内的热水或者蒸汽；（三）迁移、改动热力负荷控制装置；（四）其他影响供热系统正常运行和用热质量的行为。
任一情形 · 「工业热力使用单位违反本条例第二十条规定，有下列行为之一的，由市工业热力管理机构责令限期改正，对情节严重或者拒绝改正的单位可以中止供热，并处以三万元以上五万元以下的罚款：」
-/
def check_e37fe7aefd50_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e37fe7aefd50_26 (x1 x2 x3 x4 : Bool) :
    check_e37fe7aefd50_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e37fe7aefd50_26, and_assoc]
example : (check_e37fe7aefd50_26 false false false false, check_e37fe7aefd50_26 false false false true, check_e37fe7aefd50_26 true false false false) =
    (false, true, true) := by decide

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文
第十五条　工会劳动法律监督员的调查意见须经劳动法律监督委员会审核；确认用人单位违法的，工会应当向用人单位发出《工会劳动法律监督意见书》。用人单位接到《工会劳动法律监督意见书》后，应当采取整改措施，并在15日内向工会作出书面答复。用人单位不予整改的，市和区、县（市）工会可以向同级政府有关部门发出《工会劳动法律监督建议书》。政府有关部门应当依法作出处理决定，并将结果书面通知工会。
日数余量 · 「15日内」
-/
def check_fe5935cf430c_15 := remaining .day 15
theorem rule_fe5935cf430c_15 (used : Nat) :
    (∃ r : Int, check_fe5935cf430c_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fe5935cf430c_15 .day 14, check_fe5935cf430c_15 .day 15, check_fe5935cf430c_15 .day 16, check_fe5935cf430c_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文
第二十八条　本条例自2023年6月1日起施行。
施行日 · 「本条例自2023年6月1日起施行。」
-/
def check_62c7126ac2c4_28 := reached 20230601
theorem rule_62c7126ac2c4_28 (d : Nat) (h : check_62c7126ac2c4_28 d) (later : Nat) (le : d ≤ later) :
    check_62c7126ac2c4_28 later := reached_later h le
example : ¬ check_62c7126ac2c4_28 20230531 ∧ check_62c7126ac2c4_28 20230601 := by
  unfold check_62c7126ac2c4_28 reached
  decide

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文
第十七条　施工总承包单位应当自建筑工程取得施工许可证之日起二十个工作日内（依法不需要办理施工许可证的建筑工程自签订施工合同之日起二十个工作日之内），持营业执照副本、与建设单位签订的建筑工程施工合同在经办银行开立工资保证金专门账户存储工资保证金。
工资保证金实行差异化存储办法，对一定时期内未发生工资拖欠的单位实行减免措施，对发生工资拖欠的单位适当提高存储比例。工资保证金可以用金融机构保函替代。
施工总承包单位应当按照国家有关规定开设农民工工资专用账户，并通过专用账户向农民工支付工资。
推行分包单位委托施工总承包单位统一代发农民工工资制度。
工作日数余量 · 「自建筑工程取得施工许可证之日起二十个工作日内」
-/
def check_8c80b917b285_17 := remaining .workday 20
theorem rule_8c80b917b285_17 (used : Nat) :
    (∃ r : Int, check_8c80b917b285_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_8c80b917b285_17 .workday 19, check_8c80b917b285_17 .workday 20, check_8c80b917b285_17 .workday 21, check_8c80b917b285_17 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文
第三十六条　违反本条例第十五条规定，建设单位未依法提供工程款支付担保的，由市或者工程所在地的区、县（市）建设主管部门按照职责责令限期改正；逾期不改正的，责令项目停工，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_8c80b917b285_36 := inBand 5000000 10000000
theorem rule_8c80b917b285_36 (fen : Nat) :
    check_8c80b917b285_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_8c80b917b285_36 4999999, check_8c80b917b285_36 5000000, check_8c80b917b285_36 10000000, check_8c80b917b285_36 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文
第三十七条　违反本条例第二十条规定，施工总承包单位、分包单位未实行建筑工人实名制管理的，由市或者工程所在地的区、县（市）建设主管部门按照职责责令限期改正；逾期不改正的，责令项目停工，并处五万元以上十万元以下的罚款；情节严重的，给予施工单位限制承接新工程、降低资质等级、吊销资质证书等处罚。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_8c80b917b285_37 := inBand 5000000 10000000
theorem rule_8c80b917b285_37 (fen : Nat) :
    check_8c80b917b285_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_8c80b917b285_37 4999999, check_8c80b917b285_37 5000000, check_8c80b917b285_37 10000000, check_8c80b917b285_37 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文
第五十条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_f4a13763b3db_50 := reached 20231201
theorem rule_f4a13763b3db_50 (d : Nat) (h : check_f4a13763b3db_50 d) (later : Nat) (le : d ≤ later) :
    check_f4a13763b3db_50 later := reached_later h le
example : ¬ check_f4a13763b3db_50 20231130 ∧ check_f4a13763b3db_50 20231201 := by
  unfold check_f4a13763b3db_50 reached
  decide

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文
第七条　设立技术贸易机构或技术贸易服务机构应当具备下列条件：（一）有明确的经营、服务范围和与其相对应的名称；（二）有与经营和服务范围、规模相适应的专业技术人员和管理人员；（三）有固定的场所、设施和与经营规模相适应的资金；（四）有组织章程和服务规范。
全部条件 · 「设立技术贸易机构或技术贸易服务机构应当具备下列条件：」
-/
def check_9eb3f11d76c3_7 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_9eb3f11d76c3_7 (x1 x2 x3 x4 : Bool) :
    check_9eb3f11d76c3_7 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_9eb3f11d76c3_7, and_assoc]
example : (check_9eb3f11d76c3_7 true true true true, check_9eb3f11d76c3_7 true true true false, check_9eb3f11d76c3_7 false true true true) =
    (true, false, false) := by decide

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文
第十条　在技术贸易和技术贸易服务活动中，禁止下列行为：（一）窃取或者侵占他人拥有的技术秘密；（二）以欺骗、胁迫等手段从事技术贸易和技术贸易服务活动。
禁止行为 · 「在技术贸易和技术贸易服务活动中，禁止下列行为：」
-/
def check_9eb3f11d76c3_10 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_9eb3f11d76c3_10 (x1 x2 : Bool) :
    check_9eb3f11d76c3_10 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_9eb3f11d76c3_10]
example : (check_9eb3f11d76c3_10 false false, check_9eb3f11d76c3_10 false true, check_9eb3f11d76c3_10 true false) =
    (false, true, true) := by decide

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文
第二十一条　违反本条例第七条、第八条规定，在禁止吸烟的室内公共场所、公共交通工具内、室外区域吸烟的，由市或者区、县（市）相关主管部门给予警告，可以处二十元以上五十元以下罚款；在未成年人集中活动的室内公共场所、室外区域吸烟的，由市或者区、县（市）卫生健康、教育、市场监督管理等主管部门按照职责分工责令改正，给予警告，可以并处五百元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_2b3a1814a6e5_21 := inBand 2000 5000
theorem rule_2b3a1814a6e5_21 (fen : Nat) :
    check_2b3a1814a6e5_21 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_2b3a1814a6e5_21 1999, check_2b3a1814a6e5_21 2000, check_2b3a1814a6e5_21 5000, check_2b3a1814a6e5_21 5001) =
    (false, true, true, false) := by decide

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文
第二十八条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_2b3a1814a6e5_28 := reached 20211001
theorem rule_2b3a1814a6e5_28 (d : Nat) (h : check_2b3a1814a6e5_28 d) (later : Nat) (le : d ≤ later) :
    check_2b3a1814a6e5_28 later := reached_later h le
example : ¬ check_2b3a1814a6e5_28 20210930 ∧ check_2b3a1814a6e5_28 20211001 := by
  unfold check_2b3a1814a6e5_28 reached
  decide

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文
第二十条　政务部门因依法履行职责的需要，可以直接通过共享平台获取无条件共享类政务数据资源。
有条件共享类政务数据资源，政务数据资源需求部门（以下简称需求部门）应当向提供政务数据资源的政务部门（以下简称提供部门）提出申请，提供部门应当自收到申请之日起五个工作日内予以答复。
提供部门同意共享的，应当授予相应共享权限，需求部门通过共享平台获取；提供部门不同意共享的，应当提供法律、法规或者规章依据。
工作日数余量 · 「自收到申请之日起五个工作日内」
-/
def check_b0fc2a046ba2_20 := remaining .workday 5
theorem rule_b0fc2a046ba2_20 (used : Nat) :
    (∃ r : Int, check_b0fc2a046ba2_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_b0fc2a046ba2_20 .workday 4, check_b0fc2a046ba2_20 .workday 5, check_b0fc2a046ba2_20 .workday 6, check_b0fc2a046ba2_20 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文
第二十三条　在"一宫两陵"保护范围内，禁止下列行为：（一）损毁古建筑物及附属物的；（二）砍伐、破坏和擅自移植古树名木及风景林木的；（三）损坏保护设施的；（四）在文物和保护设施上涂污、刻画、张贴和攀登的；（五）修建墓地和埋葬骨灰的；（六）野炊及易引起火灾的；（七）随地吐痰、便溺、乱扔杂物，乱倒垃圾和污水的；（八）在设有禁止吸烟标志区域内吸烟的；（九）在设有禁止拍照标志区域内拍照的；（十）其他有损文物、有碍景观的。
禁止行为 · 「在"一宫两陵"保护范围内，禁止下列行为：」
-/
def check_61f5ef844891_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_61f5ef844891_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_61f5ef844891_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_61f5ef844891_23, and_assoc]
example : (check_61f5ef844891_23 false false false false false false false false false false, check_61f5ef844891_23 false false false false false false false false false true, check_61f5ef844891_23 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文
第二十六条　有下列行为之一的，市人民政府应当给予表彰或奖励：（一）在"一宫两陵"保护科学技术方面有重要发明创造或者其他重要贡献的；（二）在"一宫两陵"保护、管理、安全保卫等工作中成绩显著的；（三）其他对"一宫两陵"保护做出突出贡献的。
任一情形 · 「有下列行为之一的，市人民政府应当给予表彰或奖励：」
-/
def check_61f5ef844891_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_61f5ef844891_26 (x1 x2 x3 : Bool) :
    check_61f5ef844891_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_61f5ef844891_26, and_assoc]
example : (check_61f5ef844891_26 false false false, check_61f5ef844891_26 false false true, check_61f5ef844891_26 true false false) =
    (false, true, true) := by decide

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文
第二十七条　违反本条例规定，有下列行为之一的，由市文物行政部门责令改正：（一）未经批准擅自在"一宫两陵"保护范围内进行考古发掘的；（二）未经批准擅自对"一宫两陵"古建筑进行测绘的。
任一情形 · 「违反本条例规定，有下列行为之一的，由市文物行政部门责令改正：」
-/
def check_61f5ef844891_27 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_61f5ef844891_27 (x1 x2 : Bool) :
    check_61f5ef844891_27 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_61f5ef844891_27]
example : (check_61f5ef844891_27 false false, check_61f5ef844891_27 false true, check_61f5ef844891_27 true false) =
    (false, true, true) := by decide

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文
第二十九条　违反本条例规定，在"一宫两陵"文物和保护设施上涂污、刻画的，由公安机关或"一宫两陵"管理单位给予警告，视其情节，并处50元以上1000元以下罚款。
罚款区间 · 「50元以上1000元以下罚款」
-/
def check_61f5ef844891_29 := inBand 5000 100000
theorem rule_61f5ef844891_29 (fen : Nat) :
    check_61f5ef844891_29 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 95000 :=
  offset_iff 5000 100000 fen (by decide)
example : (check_61f5ef844891_29 4999, check_61f5ef844891_29 5000, check_61f5ef844891_29 100000, check_61f5ef844891_29 100001) =
    (false, true, true, false) := by decide

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文
第三十条　违反本条例规定，"一宫两陵"管理单位未按国家有关规定配备防火、防盗、防自然损坏设施的，由市文物行政部门责令改正，可并处1000元以上2万元以下罚款。
罚款区间 · 「1000元以上2万元以下罚款」
-/
def check_61f5ef844891_30 := inBand 100000 2000000
theorem rule_61f5ef844891_30 (fen : Nat) :
    check_61f5ef844891_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_61f5ef844891_30 99999, check_61f5ef844891_30 100000, check_61f5ef844891_30 2000000, check_61f5ef844891_30 2000001) =
    (false, true, true, false) := by decide

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文
第三十一条　违反本条例规定，有下列行为之一，尚不构成犯罪的，由市文物行政部门责令停工，责令拆除违法修建的建筑物、构筑物，造成严重后果的，处5万元以上50万元以下罚款；情节严重的，由原发证机关吊销资质证书：（一）未经批准擅自修缮"一宫两陵"文物，明显改变文物原状的；（二）未取得文物保护工程资质证书，擅自从事"一宫两陵"文物修缮的；（三）未经批准擅自在"一宫两陵"保护范围内进行建设工程或者爆破、钻探、挖掘等作业的；（四）在"一宫两陵"建设控制地带内进行建设工程，其工程设计方案未经批准，对"一宫两陵"历史风貌造成破坏的。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_61f5ef844891_31 := inBand 5000000 50000000
theorem rule_61f5ef844891_31 (fen : Nat) :
    check_61f5ef844891_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_61f5ef844891_31 4999999, check_61f5ef844891_31 5000000, check_61f5ef844891_31 50000000, check_61f5ef844891_31 50000001) =
    (false, true, true, false) := by decide

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文
第四十一条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_290cf068bc0e_41 := reached 20240501
theorem rule_290cf068bc0e_41 (d : Nat) (h : check_290cf068bc0e_41 d) (later : Nat) (le : d ≤ later) :
    check_290cf068bc0e_41 later := reached_later h le
example : ¬ check_290cf068bc0e_41 20240430 ∧ check_290cf068bc0e_41 20240501 := by
  unfold check_290cf068bc0e_41 reached
  decide

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文
第二十六条　违反本条例，有下列行为之一的，由市或者区、县档案行政管理部门
责令限期改正，并视情节轻重，由市或者区、县档案行政管理部门、有关主管部门对有关负责人和直接责任者给予行政处分：（一）拒不按照规定对档案实行集中统一管理的；（二）不按规定将应当归档的材料移交档案机构或者据为己有的；（三）不按规定向档案馆移交档案的；（四）不按规定向社会开放和提供利用档案的；（五）未经档案验收或者档案验收不合格的重点建设工程、科学技术研究、技术改造项目进行验收、鉴定的；（六）档案保管不符合规定，或者因保管不当造成档案破损、霉变、散失的；（七）拒绝接受档案行政管理部门监督检查或者拒不改正的。
任一情形 · 「违反本条例，有下列行为之一的，由市或者区、县档案行政管理部门责令限期改正，并视情节轻重，由市或者区、县档案行政管理部门、有关主管部门对有关负责人和直接责任者给予行政处分：」
-/
def check_f70145dd7620_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f70145dd7620_26 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f70145dd7620_26 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f70145dd7620_26, and_assoc]
example : (check_f70145dd7620_26 false false false false false false false, check_f70145dd7620_26 false false false false false false true, check_f70145dd7620_26 true false false false false false false) =
    (false, true, true) := by decide

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文
第二十七条　违反本条例，有下列行为之一的，由市档案行政管理部门责令限期改正或者责令撤销：（一）擅自设置档案馆的；（二）不按规定范围接收档案进馆的；（三）未经审核同意发布专业档案工作业务规范和档案馆收集档案范围的。
任一情形 · 「违反本条例，有下列行为之一的，由市档案行政管理部门责令限期改正或者责令撤销：」
-/
def check_f70145dd7620_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f70145dd7620_27 (x1 x2 x3 : Bool) :
    check_f70145dd7620_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f70145dd7620_27, and_assoc]
example : (check_f70145dd7620_27 false false false, check_f70145dd7620_27 false false true, check_f70145dd7620_27 true false false) =
    (false, true, true) := by decide

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文
第二十八条　违反本条例，有下列行为之一的，由市或者区、县档案行政管理部门给予警告，可以对单位并处1000元以上10000元以下的罚款，对有关负责人和直接责任者分别处以100元以上1000元以下的罚款，并追回其档案：（一）损毁、丢失属于国家所有的档案的；（二）擅自提供、抄录、公布销毁属于国家所有的档案的；（三）涂改、伪造档案的。
罚款区间 · 「1000元以上10000元以下的罚款」
-/
def check_f70145dd7620_28 := inBand 100000 1000000
theorem rule_f70145dd7620_28 (fen : Nat) :
    check_f70145dd7620_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f70145dd7620_28 99999, check_f70145dd7620_28 100000, check_f70145dd7620_28 1000000, check_f70145dd7620_28 1000001) =
    (false, true, true, false) := by decide

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文
第四十条　建设单位违反本条例规定，由行政执法部门按照下列规定给予处罚：（一）违反供热专项规划擅自建设热源的，责令停止建设；逾期不改正的，予以拆除，并处十万元以上二十万元以下罚款；（二）违反供热专项规划擅自并入管网的，责令限期改正，补办相关手续；逾期不改正的，按照收费面积每平方米十元的标准处以罚款；（三）供热设施建设不符合国家有关技术标准、规范和要求的，责令限期改正，逾期不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_8bc4ec1029c8_40 := inBand 10000000 20000000
theorem rule_8bc4ec1029c8_40 (fen : Nat) :
    check_8bc4ec1029c8_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_8bc4ec1029c8_40 9999999, check_8bc4ec1029c8_40 10000000, check_8bc4ec1029c8_40 20000000, check_8bc4ec1029c8_40 20000001) =
    (false, true, true, false) := by decide

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文
第四十一条　相关单位或者供热单位违反本条例规定，有下列行为之一的，由行政执法部门责令限期改正；逾期不改正的，处三万元以上十万元以下罚款；给用热户造成损失的，依法予以赔偿；情节严重的，由市供热管理机构吊销经营许可证：（一）不按照供热运行期规定供热的；（二）擅自改建、拆除、迁移供热设施的；（三）因擅自停热、不按照规定供热或者不及时抢修，影响用热户经营、生活的；（四）使用有关部门限制、淘汰的供热设备、产品的；（五）供热设施未经验收或者验收不合格而交付使用的；（六）擅自转让供热许可证或者供热设施的。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_8bc4ec1029c8_41 := inBand 3000000 10000000
theorem rule_8bc4ec1029c8_41 (fen : Nat) :
    check_8bc4ec1029c8_41 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_8bc4ec1029c8_41 2999999, check_8bc4ec1029c8_41 3000000, check_8bc4ec1029c8_41 10000000, check_8bc4ec1029c8_41 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文
第四十二条　单位和个人违反本条例第二十一条规定，从事危害共用供热设施安全活动的，由行政执法部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款；情节严重的，处三万元以上十万元以下罚款；造成损失的，依法予以赔偿。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_8bc4ec1029c8_42 := inBand 200000 1000000
theorem rule_8bc4ec1029c8_42 (fen : Nat) :
    check_8bc4ec1029c8_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_8bc4ec1029c8_42 199999, check_8bc4ec1029c8_42 200000, check_8bc4ec1029c8_42 1000000, check_8bc4ec1029c8_42 1000001) =
    (false, true, true, false) := by decide

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文
第十三条　施工图设计文件审查机构应当依法对民用建筑工程项目的施工图设计文件进行审查。未经审查或者经审查不符合民用建筑节能强制性标准的，建设行政主管部
门不得颁发施工许可证。审查合格的工程项目，建设单位应当在收到审查报告之日起10日内向市民用建筑节能管理机构备案。
日数余量 · 「10日内」
-/
def check_55810b30d087_13 := remaining .day 10
theorem rule_55810b30d087_13 (used : Nat) :
    (∃ r : Int, check_55810b30d087_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_55810b30d087_13 .day 9, check_55810b30d087_13 .day 10, check_55810b30d087_13 .day 11, check_55810b30d087_13 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文
第十四条　市规划部门进行民用建筑规划审查时，应当就设计方案是否符合民用建筑节能强制性标准征求市建设行政主管部门的意见；对不符合民用建筑节能强制性标准的，不得颁发建设工程规划许可证。市建设行政主管部门应当在收到市规划部门征求意见材料之日起10日内提出书面意见。
日数余量 · 「10日内」
-/
def check_55810b30d087_14 := remaining .day 10
theorem rule_55810b30d087_14 (used : Nat) :
    (∃ r : Int, check_55810b30d087_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_55810b30d087_14 .day 9, check_55810b30d087_14 .day 10, check_55810b30d087_14 .day 11, check_55810b30d087_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文
第三十四条　违反本条例规定，施工单位擅自改变民用建筑节能设计，使用不符合施工图设计文件要求的墙体材料、保温材料、门窗、采暖制冷系统和照明设备的，由建设行政主管部门责令改正，处10万元以上20万元以下的罚款；情节严重的，责令停业整顿，降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
罚款区间 · 「10万元以上20万元以下的罚款」
-/
def check_55810b30d087_34 := inBand 10000000 20000000
theorem rule_55810b30d087_34 (fen : Nat) :
    check_55810b30d087_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_55810b30d087_34 9999999, check_55810b30d087_34 10000000, check_55810b30d087_34 20000000, check_55810b30d087_34 20000001) =
    (false, true, true, false) := by decide

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文
第三十五条　违反本条例规定，监理单位未按照民用建筑节能强制性标准实施监理的，由建设行政主管部门责令限期改正；逾期未改正的，处10万元以上30万元以下罚款；情节严重的，责令停业整顿，降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
罚款区间 · 「10万元以上30万元以下罚款」
-/
def check_55810b30d087_35 := inBand 10000000 30000000
theorem rule_55810b30d087_35 (fen : Nat) :
    check_55810b30d087_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_55810b30d087_35 9999999, check_55810b30d087_35 10000000, check_55810b30d087_35 30000000, check_55810b30d087_35 30000001) =
    (false, true, true, false) := by decide

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文
第四十四条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_2fdd046dfc54_44 := reached 20250101
theorem rule_2fdd046dfc54_44 (d : Nat) (h : check_2fdd046dfc54_44 d) (later : Nat) (le : d ≤ later) :
    check_2fdd046dfc54_44 later := reached_later h le
example : ¬ check_2fdd046dfc54_44 20241231 ∧ check_2fdd046dfc54_44 20250101 := by
  unfold check_2fdd046dfc54_44 reached
  decide

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文
第五十条　排入城市排水管网并进入污水集中处理设施进行处理的污水，应当符合国家规定的排放标准要求；有下列情形之一的，应当进行预处理，并达到规定的标准：
（一）排放含有毒有害水污染物名录内的污染物；
（二）医疗卫生机构产生的含有病原体的污水；
（三）含有难以生物降解有机污染物的废水；
（四）可能影响公共污水处理设施正常运行的废水。
任一情形 · 「有下列情形之一的，应当进行预处理，并达到规定的标准：」
-/
def check_f52b376657da_50 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f52b376657da_50 (x1 x2 x3 x4 : Bool) :
    check_f52b376657da_50 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f52b376657da_50, and_assoc]
example : (check_f52b376657da_50 false false false false, check_f52b376657da_50 false false false true, check_f52b376657da_50 true false false false) =
    (false, true, true) := by decide

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文
第五十八条　违反本条例第四十条规定，有下列行为之一的，由市或者区、县（市）生态环境主管部门责令停止违法行为，采取治理措施消除污染，处以罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）未采取防渗漏等措施，或者未建设地下水水质监测井进行监测；
（二）加油站、采油厂等的地下油罐未使用双层罐或者采取建造防渗池等其他有效措施，或者未进行防渗漏监测；
（三）利用无防渗漏措施的沟渠、坑塘等输送或者存贮含有毒有害污染物的废水、含病原体的污水或者其他废弃物。
（四）未按照规定采取防护性措施。
有前款第一项、第二项行为之一的，处二万元以上二十万元以下的罚款。有前款第三项、第四项情形之一的，处十万元以上一百万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_f52b376657da_58 := inBand 2000000 20000000
theorem rule_f52b376657da_58 (fen : Nat) :
    check_f52b376657da_58 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_f52b376657da_58 1999999, check_f52b376657da_58 2000000, check_f52b376657da_58 20000000, check_f52b376657da_58 20000001) =
    (false, true, true, false) := by decide

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文
第六十条　违反本条例第五十一条第二款规定，新建、改建、扩建的排水管网未按照国家有关规定实施雨污分流，将雨污管网混接的，由市或者区、县（市）水务主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下的罚款，对个人处二万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_f52b376657da_60 := inBand 10000000 20000000
theorem rule_f52b376657da_60 (fen : Nat) :
    check_f52b376657da_60 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_f52b376657da_60 9999999, check_f52b376657da_60 10000000, check_f52b376657da_60 20000000, check_f52b376657da_60 20000001) =
    (false, true, true, false) := by decide

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文
第六十一条　违反本条例第五十二条第三款规定，擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧城镇污水处理设施产生的污泥和处理后的污泥的，由市或者区、县（市）城镇排水主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处二十万元以上二百万元以下的罚款；对直接负责的主管人员和其他直接责任人员处二万元以上十万元以下的罚款；造成严重后果的，处二百万元以上五百万元以下的罚款。情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「二十万元以上二百万元以下的罚款」
-/
def check_f52b376657da_61 := inBand 20000000 200000000
theorem rule_f52b376657da_61 (fen : Nat) :
    check_f52b376657da_61 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_f52b376657da_61 19999999, check_f52b376657da_61 20000000, check_f52b376657da_61 200000000, check_f52b376657da_61 200000001) =
    (false, true, true, false) := by decide

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文
第二十八条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_a94f6905ce35_28 := reached 20240101
theorem rule_a94f6905ce35_28 (d : Nat) (h : check_a94f6905ce35_28 d) (later : Nat) (le : d ≤ later) :
    check_a94f6905ce35_28 later := reached_later h le
example : ¬ check_a94f6905ce35_28 20231231 ∧ check_a94f6905ce35_28 20240101 := by
  unfold check_a94f6905ce35_28 reached
  decide

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文
第二十四条　禁止下列破坏湿地及其生态功能的行为：
（一）开（围）垦、排干自然湿地、永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）破坏湿地野生动物栖息地和迁徙洄游通道；
（六）擅自建设风力发电设施、光伏发电设施、建筑物和构筑物；
（七）其他破坏湿地及其生态功能的活动。
禁止行为 · 「禁止下列破坏湿地及其生态功能的行为：」
-/
def check_72b2a6ac4a80_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_72b2a6ac4a80_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_72b2a6ac4a80_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_72b2a6ac4a80_24, and_assoc]
example : (check_72b2a6ac4a80_24 false false false false false false false, check_72b2a6ac4a80_24 false false false false false false true, check_72b2a6ac4a80_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文
第二十二条　燃气经营者不得有下列行为：
（一）拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品或者接受其提供的服务；
（七）擅自为非自有气瓶充装燃气；
（八）利用燃气槽车、贮罐等直接充装气瓶，或者使用气瓶相互灌充；
（九）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（十）冒用其他企业名称或者标识从事燃气经营、服务活动。
禁止行为 · 「燃气经营者不得有下列行为：」
-/
def check_0c4013472330_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_0c4013472330_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_0c4013472330_22 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_0c4013472330_22, and_assoc]
example : (check_0c4013472330_22 false false false false false false false false false false, check_0c4013472330_22 false false false false false false false false false true, check_0c4013472330_22 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文
第三十九条　违反本条例第十六条规定，燃气经营者未向燃气用户持续、稳定、安全供应符合国家质量标准的燃气，或者未对燃气用户的燃气设施定期进行安全检查的，由市或者区、县（市）城乡建设主管部门责令限期改正，处二万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_0c4013472330_39 := inBand 2000000 10000000
theorem rule_0c4013472330_39 (fen : Nat) :
    check_0c4013472330_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_0c4013472330_39 1999999, check_0c4013472330_39 2000000, check_0c4013472330_39 10000000, check_0c4013472330_39 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文
第四十条　违反本条例第三十四条规定，在燃气设施保护范围内未与燃气经营者共同制定燃气设施保护方案、采取相应的安全保护措施，从事敷设管道、打桩、顶进、挖掘、钻探等可能影响燃气设施安全活动的，由市或者区、县（市）城乡建设主管部门责令改正，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_0c4013472330_40 := inBand 5000000 10000000
theorem rule_0c4013472330_40 (fen : Nat) :
    check_0c4013472330_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0c4013472330_40 4999999, check_0c4013472330_40 5000000, check_0c4013472330_40 10000000, check_0c4013472330_40 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文
第四十二条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_0c4013472330_42 := reached 20210101
theorem rule_0c4013472330_42 (d : Nat) (h : check_0c4013472330_42 d) (later : Nat) (le : d ≤ later) :
    check_0c4013472330_42 later := reached_later h le
example : ¬ check_0c4013472330_42 20201231 ∧ check_0c4013472330_42 20210101 := by
  unfold check_0c4013472330_42 reached
  decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文
第十四条　物业服务企业应当在承接验收手续办理完毕后三十日内，到物业所在地的区、县（市）房产主管部门备案。
物业服务企业应当在备案后十五日内将备案情况，在物业管理区域内显著位置公告。
日数余量 · 「三十日内」
-/
def check_81d0ef21968e_14 := remaining .day 30
theorem rule_81d0ef21968e_14 (used : Nat) :
    (∃ r : Int, check_81d0ef21968e_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_81d0ef21968e_14 .day 29, check_81d0ef21968e_14 .day 30, check_81d0ef21968e_14 .day 31, check_81d0ef21968e_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文
第二十二条　业主委员会由业主大会会议选举产生，业主委员会委员、候补委员应当是物业管理区域内的业主，并符合下列条件：
（一）具有完全民事行为能力；
（二）遵守国家有关法律、法规以及管理规约、业主大会议事规则，履行业主义务；
（三）热心公益事业，责任心强，公正廉洁，具有一定的公信力、组织能力、文化水平和良好的个人信用记录；
（四）本人、配偶及其亲属未在本物业管理区域物业服务企业或者建设单位任职；
（五）具备与履行职责相适应的工作时间。
业主委员会由五至十一名委员单数组成，每届任期不超过五年，可以连选连任。业主委员会应当自选举产生之日起七日内召开首次会议，推选业主委员会主任、副主任。
业主大会在选举业主委员会委员的同时，可以选举出业主委员会候补委员。候补委员列席业主委员会会议，不具有表决权。在个别业主委员会委员资格终止时，经业主委员会决定，从候补委员中按照得票多少依次递补，并在物业管理区域内显著位置进行不少于七日的公示。
日数余量 · 「自选举产生之日起七日内」
-/
def check_81d0ef21968e_22 := remaining .day 7
theorem rule_81d0ef21968e_22 (used : Nat) :
    (∃ r : Int, check_81d0ef21968e_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_81d0ef21968e_22 .day 6, check_81d0ef21968e_22 .day 7, check_81d0ef21968e_22 .day 8, check_81d0ef21968e_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文
第二十四条　业主委员会应当自选举产生之日起三十日内，持下列资料向物业所在地的区、县（市）房产主管部门办理备案手续：
（一）业主大会成立和业主委员会选举决议；
（二）管理规约；
（三）业主大会议事规则；
（四）业主委员会主任、副主任以及其他成员名单；
（五）业主大会决定的其他重大事项。
符合备案条件的，区、县（市）房产主管部门应当自收到备案资料后十日内予以备案并出具备案证明。
业主委员会任期内，备案内容发生变更的，业主委员会应当自变更之日起三十日内将变更内容书面报告备案部门。
业主委员会应当依法刻制和使用印章。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_81d0ef21968e_24 := remaining .day 30
theorem rule_81d0ef21968e_24 (used : Nat) :
    (∃ r : Int, check_81d0ef21968e_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_81d0ef21968e_24 .day 29, check_81d0ef21968e_24 .day 30, check_81d0ef21968e_24 .day 31, check_81d0ef21968e_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
