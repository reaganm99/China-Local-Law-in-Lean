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

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文
第二十八条　承办单位有下列情形之一的，市和县、区热线工作机构进行分级督办：
（一）超出办理时限未办理热线事项的；
（二）来电人多次、集中反映热线事项未解决的；
（三）知识库维护更新不及时，更新内容不符合要求的；
（四）其他需要督办的事项。
任一情形 · 「承办单位有下列情形之一的，市和县、区热线工作机构进行分级督办：」
-/
def check_55188a4fd589_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_55188a4fd589_28 (x1 x2 x3 x4 : Bool) :
    check_55188a4fd589_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_55188a4fd589_28, and_assoc]
example : (check_55188a4fd589_28 false false false false, check_55188a4fd589_28 false false false true, check_55188a4fd589_28 true false false false) =
    (false, true, true) := by decide

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文
第四十四条　本条例自2018年9月1日起施行。
施行日 · 「本条例自2018年9月1日起施行。」
-/
def check_55188a4fd589_44 := reached 20180901
theorem rule_55188a4fd589_44 (d : Nat) (h : check_55188a4fd589_44 d) (later : Nat) (le : d ≤ later) :
    check_55188a4fd589_44 later := reached_later h le
example : ¬ check_55188a4fd589_44 20180831 ∧ check_55188a4fd589_44 20180901 := by
  unfold check_55188a4fd589_44 reached
  decide

/- 《济南市人工影响天气安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf8b3d973009
原文
第六条　有下列情形之一的，市、区县气象主管机构应当适时组织实施人工影响天气作业：
（一）地下水水位低于预警水位需要增雨保泉的；
（二）出现干旱或者危害农作物的冰雹天气的；
（三）发生森林火灾或者森林长期处于高火险等级时段的；
（四）出现重污染天气或者重要生态系统需要保护修复的；
（五）国家规定重大活动保障需要的；
（六）其他需要实施人工影响天气作业的情形。
任一情形 · 「有下列情形之一的，市、区县气象主管机构应当适时组织实施人工影响天气作业：」
-/
def check_db1af6d6b201_6 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_db1af6d6b201_6 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_db1af6d6b201_6 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_db1af6d6b201_6, and_assoc]
example : (check_db1af6d6b201_6 false false false false false false, check_db1af6d6b201_6 false false false false false true, check_db1af6d6b201_6 true false false false false false) =
    (false, true, true) := by decide

/- 《济南市人工影响天气安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf8b3d973009
原文
第十一条　本规定自2024年1月1日起施行。
施行日 · 「本规定自2024年1月1日起施行。」
-/
def check_db1af6d6b201_11 := reached 20240101
theorem rule_db1af6d6b201_11 (d : Nat) (h : check_db1af6d6b201_11 d) (later : Nat) (le : d ≤ later) :
    check_db1af6d6b201_11 later := reached_later h le
example : ¬ check_db1af6d6b201_11 20231231 ∧ check_db1af6d6b201_11 20240101 := by
  unfold check_db1af6d6b201_11 reached
  decide

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文
第二十四条　本规定自2019年10月1日起施行。
施行日 · 「本规定自2019年10月1日起施行。」
-/
def check_a7862a613140_24 := reached 20191001
theorem rule_a7862a613140_24 (d : Nat) (h : check_a7862a613140_24 d) (later : Nat) (le : d ≤ later) :
    check_a7862a613140_24 later := reached_later h le
example : ¬ check_a7862a613140_24 20190930 ∧ check_a7862a613140_24 20191001 := by
  unfold check_a7862a613140_24 reached
  decide

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文
第三十三条　企业召开职工代表大会，由企业工会提前二十日将本次职工代表大会筹备方案报上一级工会预审，上一级工会应当自收到筹备方案之日起三日内提出指导意见。三日内未提出的，视为同意。企业工会应当自职工代表大会闭会后七日内，将本次职工代表大会的会议资料报上一级工会备案。
日数余量 · 「自收到筹备方案之日起三日内」
-/
def check_441b8cf717e2_33 := remaining .day 3
theorem rule_441b8cf717e2_33 (used : Nat) :
    (∃ r : Int, check_441b8cf717e2_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_441b8cf717e2_33 .day 2, check_441b8cf717e2_33 .day 3, check_441b8cf717e2_33 .day 4, check_441b8cf717e2_33 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文
第四十三条　厂务公开应当按照下列程序进行：
（一）厂务公开责任人组织提出厂务公开方案；
（二）厂务公开领导机构审查和通过公开方案；
（三）厂务公开领导机构按照方案确定的具体内容、时间、范围和形式进行公开；
（四）厂务公开领导机构对公开情况实施监督，并组织收集职工的意见和建议；
（五）厂务公开领导机构应当自收到职工意见和建议之日起三十日内向职工反馈。
日数余量 · 「自收到职工意见和建议之日起三十日内」
-/
def check_441b8cf717e2_43 := remaining .day 30
theorem rule_441b8cf717e2_43 (used : Nat) :
    (∃ r : Int, check_441b8cf717e2_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_441b8cf717e2_43 .day 29, check_441b8cf717e2_43 .day 30, check_441b8cf717e2_43 .day 31, check_441b8cf717e2_43 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文
第六十二条　企业及其法定代表人、经营管理者等违反本条例规定，有下列情形之一的，县级以上人民政府以及有关部门应当依法处理：
（一）拒不建立或者实行民主管理制度的；
（二）不按照规定召开职工代表大会或者实行厂务公开的；
（三）应当提交职工代表大会审议、通过、决定、选举的事项而不提交的；
（四）拒不执行职工代表大会决定的；
（五）拒绝职工董事、职工监事依法参加董事会、监事会，或者以其他方式妨碍职工董事、职工监事行使职权的；
（六）打击报复职工代表、职工董事、职工监事的；
（七）其他违反本条例规定的行为。
任一情形 · 「企业及其法定代表人、经营管理者等违反本条例规定，有下列情形之一的，县级以上人民政府以及有关部门应当依法处理：」
-/
def check_441b8cf717e2_62 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_441b8cf717e2_62 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_441b8cf717e2_62 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_441b8cf717e2_62, and_assoc]
example : (check_441b8cf717e2_62 false false false false false false false, check_441b8cf717e2_62 false false false false false false true, check_441b8cf717e2_62 true false false false false false false) =
    (false, true, true) := by decide

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文
第六十九条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_3f81740941e3_69 := reached 20220301
theorem rule_3f81740941e3_69 (d : Nat) (h : check_3f81740941e3_69 d) (later : Nat) (le : d ≤ later) :
    check_3f81740941e3_69 later := reached_later h le
example : ¬ check_3f81740941e3_69 20220228 ∧ check_3f81740941e3_69 20220301 := by
  unfold check_3f81740941e3_69 reached
  decide

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文
第三十二条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_0a7fa5f7b162_32 := reached 20250701
theorem rule_0a7fa5f7b162_32 (d : Nat) (h : check_0a7fa5f7b162_32 d) (later : Nat) (le : d ≤ later) :
    check_0a7fa5f7b162_32 later := reached_later h le
example : ¬ check_0a7fa5f7b162_32 20250630 ∧ check_0a7fa5f7b162_32 20250701 := by
  unfold check_0a7fa5f7b162_32 reached
  decide

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文
第三十四条　本规定自2025年9月1日起施行。
施行日 · 「本规定自2025年9月1日起施行。」
-/
def check_1f90cda263ef_34 := reached 20250901
theorem rule_1f90cda263ef_34 (d : Nat) (h : check_1f90cda263ef_34 d) (later : Nat) (le : d ≤ later) :
    check_1f90cda263ef_34 later := reached_later h le
example : ¬ check_1f90cda263ef_34 20250831 ∧ check_1f90cda263ef_34 20250901 := by
  unfold check_1f90cda263ef_34 reached
  decide

/- 《济南市公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285904bc1863
原文
第十一条　已经批准的营业性射击场（室）经有关行政机关核准停业、歇业、转业、改建、变更法定代表人和经营负责人的，应当在核准后十日内向原批准机关申请办理注销、变更登记手续。
日数余量 · 「十日内」
-/
def check_36bd767f9057_11 := remaining .day 10
theorem rule_36bd767f9057_11 (used : Nat) :
    (∃ r : Int, check_36bd767f9057_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_36bd767f9057_11 .day 9, check_36bd767f9057_11 .day 10, check_36bd767f9057_11 .day 11, check_36bd767f9057_11 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285904bc1863
原文
第十九条　违反本办法第九条规定的，责令限期改正；逾期不改正的，责令停业整顿，并处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_36bd767f9057_19 := inBand 50000 300000
theorem rule_36bd767f9057_19 (fen : Nat) :
    check_36bd767f9057_19 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_36bd767f9057_19 49999, check_36bd767f9057_19 50000, check_36bd767f9057_19 300000, check_36bd767f9057_19 300001) =
    (false, true, true, false) := by decide

/- 《济南市公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285904bc1863
原文
第二十条　违反本办法第十条、第十一条规定的，责令限期补办手续；逾期未补办的，责令停止营业，没收违法所得，可以并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_36bd767f9057_20 := inBand 100000 500000
theorem rule_36bd767f9057_20 (fen : Nat) :
    check_36bd767f9057_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_36bd767f9057_20 99999, check_36bd767f9057_20 100000, check_36bd767f9057_20 500000, check_36bd767f9057_20 500001) =
    (false, true, true, false) := by decide

/- 《济南市公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285904bc1863
原文
第二十一条　违反本办法第十二条第一款、第三款规定，活动尚未举办的，责令限期补办手续；逾期未补办的或者未经批准擅自举办活动的，责令停止举办活动、没收违法所得，可以并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_36bd767f9057_21 := inBand 100000 500000
theorem rule_36bd767f9057_21 (fen : Nat) :
    check_36bd767f9057_21 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_36bd767f9057_21 99999, check_36bd767f9057_21 100000, check_36bd767f9057_21 500000, check_36bd767f9057_21 500001) =
    (false, true, true, false) := by decide

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文
第三十一条　违反本条例规定，有下列行为之一的，由县（市、区）农村公路主管部门责令停止违法行为，可以处三万元以下罚款：
（一）损坏、擅自挪动标桩、界桩的；
（二）擅自占用、挖掘农村公路或者从事其他涉路项目作业的；
（三）擅自在农村公路上超限行驶的；
（四）履带车等可能损害农村公路的车辆擅自在公路上行驶的；
（五）损坏、破坏桥梁护栏、栏杆扶手，移动、涂改农村公路附属设施的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县（市、区）农村公路主管部门责令停止违法行为，可以处三万元以下罚款：」
-/
def check_52e8080f99df_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_52e8080f99df_31 (x1 x2 x3 x4 x5 : Bool) :
    check_52e8080f99df_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_52e8080f99df_31, and_assoc]
example : (check_52e8080f99df_31 false false false false false, check_52e8080f99df_31 false false false false true, check_52e8080f99df_31 true false false false false) =
    (false, true, true) := by decide

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文
第十条　经营者发行预付卡的金额规模应当与其自身经营能力和财务状况相匹配。
有下列情形之一的，经营者不得发行或者续办预付卡：
（一）被列为失信被执行人或者有其他严重失信行为，且信用尚未修复的；
（二）经营者法定代表人、主要负责人被列为失信被执行人，且信用尚未修复的；
（三）被列入经营异常名录的；
（四）申请注销或者正在办理注销手续的；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，经营者不得发行或者续办预付卡：」
-/
def check_d69e5555fb81_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d69e5555fb81_10 (x1 x2 x3 x4 x5 : Bool) :
    check_d69e5555fb81_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d69e5555fb81_10, and_assoc]
example : (check_d69e5555fb81_10 false false false false false, check_d69e5555fb81_10 false false false false true, check_d69e5555fb81_10 true false false false false) =
    (false, true, true) := by decide

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文
第十四条　消费者自付款之日起七日内未兑付商品或者服务的，有权要求经营者解除合同并返还全部预付款，经营者应当按照国家相关规定予以处理。
经营者就无理由退款作出对消费者更有利的约定的，按照约定处理。
日数余量 · 「自付款之日起七日内」
-/
def check_d69e5555fb81_14 := remaining .day 7
theorem rule_d69e5555fb81_14 (used : Nat) :
    (∃ r : Int, check_d69e5555fb81_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_d69e5555fb81_14 .day 6, check_d69e5555fb81_14 .day 7, check_d69e5555fb81_14 .day 8, check_d69e5555fb81_14 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文
第二十九条　违反本条例第十九条规定，经营者未通过显著方式公示相关信息的，责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_d69e5555fb81_29 := inBand 100000 1000000
theorem rule_d69e5555fb81_29 (fen : Nat) :
    check_d69e5555fb81_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_d69e5555fb81_29 99999, check_d69e5555fb81_29 100000, check_d69e5555fb81_29 1000000, check_d69e5555fb81_29 1000001) =
    (false, true, true, false) := by decide

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文
第五十四条　违反本条例规定，在历史文化名城、名镇、名村保护范围内有下列行为之一的，由市、县自然资源和规划主管部门会同同级住房和城乡建设等部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，由综合行政执法部门没收违法所得；逾期不恢复原状或者不采取其他补救措施的，市、县自然资源和规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，由综合行政执法主管部门对单位并处五十万元以上一百万元以下的罚款，对个人并处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）开山、采石、开矿等破坏传统格局和历史风貌的；
（二）占用保护规划确定保留的林地绿地、河湖水系、道路等的；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等的；
（四）法律、法规禁止的其他行为。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_bf198918c95b_54 := inBand 50000000 100000000
theorem rule_bf198918c95b_54 (fen : Nat) :
    check_bf198918c95b_54 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_bf198918c95b_54 49999999, check_bf198918c95b_54 50000000, check_bf198918c95b_54 100000000, check_bf198918c95b_54 100000001) =
    (false, true, true, false) := by decide

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文
第五十六条　违反本条例规定，损坏或者擅自迁移、拆除历史建筑的，由市、县（区）住房和城乡建设主管部门会同同级自然资源和规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，由综合行政执法主管部门没收违法所得；逾期不恢复原状或者不采取其他补救措施的，市、县（区）住房和城乡建设主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，由综合行政执法主管部门对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_bf198918c95b_56 := inBand 20000000 50000000
theorem rule_bf198918c95b_56 (fen : Nat) :
    check_bf198918c95b_56 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_bf198918c95b_56 19999999, check_bf198918c95b_56 20000000, check_bf198918c95b_56 50000000, check_bf198918c95b_56 50000001) =
    (false, true, true, false) := by decide

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文
第五十七条　违反本条例规定，未经批准，有下列行为之一的，由市、县（区）住房和城乡建设主管部门会同同级自然资源和规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，由综合行政执法主管部门没收违法所得；逾期不恢复原状或者不采取其他补救措施的，市、县（区）住房和城乡建设主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，由综合行政执法主管部门对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）在历史文化名镇、名村和历史文化街区核心保护范围内，拆除历史建筑以外的建筑物、构筑物或者其他设施的；
（二）对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的。
单位或者个人进行本条例第二十六条规定的活动，或者经批准进行本条第一款规定的活动，但是在活动过程中对传统格局、历史风貌或者历史建筑构成破坏性影响的，依照本条第一款规定予以处罚。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_bf198918c95b_57 := inBand 5000000 10000000
theorem rule_bf198918c95b_57 (fen : Nat) :
    check_bf198918c95b_57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_bf198918c95b_57 4999999, check_bf198918c95b_57 5000000, check_bf198918c95b_57 10000000, check_bf198918c95b_57 10000001) =
    (false, true, true, false) := by decide

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文
第五十八条　违反本条例规定，冒用历史文化名城、名镇、名村和历史文化街区名称的，由市、县自然资源和规划主管部门会同同级住房和城乡建设主管部门责令限期改正；逾期未改正的，由综合行政执法主管部门处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_bf198918c95b_58 := inBand 5000000 10000000
theorem rule_bf198918c95b_58 (fen : Nat) :
    check_bf198918c95b_58 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_bf198918c95b_58 4999999, check_bf198918c95b_58 5000000, check_bf198918c95b_58 10000000, check_bf198918c95b_58 10000001) =
    (false, true, true, false) := by decide

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文
第五十九条　违反本条例规定，擅自设置、移动、涂改或者损毁历史文化街区、名镇、名村标志牌的，由市、县自然资源和规划主管部门会同同级住房和城乡建设主管部门责令限期改正；逾期不改正的，由综合行政执法主管部门对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_bf198918c95b_59 := inBand 1000000 5000000
theorem rule_bf198918c95b_59 (fen : Nat) :
    check_bf198918c95b_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bf198918c95b_59 999999, check_bf198918c95b_59 1000000, check_bf198918c95b_59 5000000, check_bf198918c95b_59 5000001) =
    (false, true, true, false) := by decide

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文
第六十一条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_bf198918c95b_61 := reached 20201001
theorem rule_bf198918c95b_61 (d : Nat) (h : check_bf198918c95b_61 d) (later : Nat) (le : d ≤ later) :
    check_bf198918c95b_61 later := reached_later h le
example : ¬ check_bf198918c95b_61 20200930 ∧ check_bf198918c95b_61 20201001 := by
  unfold check_bf198918c95b_61 reached
  decide

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文
第二十二条　在泉水直接补给区保护范围内，禁止下列行为：
（一）新建、改建、扩建可能造成水体污染的建设项目；
（二）倾倒、堆放、贮存工业固体废物、生活垃圾和危险废物；
（三）建设工业固体废物、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场；
（四）法律、法规规定的其他污染水体的行为。
禁止行为 · 「在泉水直接补给区保护范围内，禁止下列行为：」
-/
def check_c423a8a4710f_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c423a8a4710f_22 (x1 x2 x3 x4 : Bool) :
    check_c423a8a4710f_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c423a8a4710f_22, and_assoc]
example : (check_c423a8a4710f_22 false false false false, check_c423a8a4710f_22 false false false true, check_c423a8a4710f_22 true false false false) =
    (false, true, true) := by decide

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文
第二十三条　在重点渗漏带保护范围内，除执行本条例第二十二条规定外，禁止下列行为：
（一）在河流底部、边坡做防渗处理；
（二）开山、采石、挖砂、取土。
禁止行为 · 「在重点渗漏带保护范围内，除执行本条例第二十二条规定外，禁止下列行为：」
-/
def check_c423a8a4710f_23 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c423a8a4710f_23 (x1 x2 : Bool) :
    check_c423a8a4710f_23 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c423a8a4710f_23]
example : (check_c423a8a4710f_23 false false, check_c423a8a4710f_23 false true, check_c423a8a4710f_23 true false) =
    (false, true, true) := by decide

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文
第三十八条　任何单位和个人对违反本条例的行为，均有权向市名泉保护主管部门举报。市名泉保护主管部门接到举报后，应当及时调查处理，并将处理结果告知举报人。对属于其他部门职权范围的，应当在三个工作日内移送有关部门，并将移送处理情况告知举报人。受移送的部门应当将处理结果告知举报人和市名泉保护主管部门。
工作日数余量 · 「三个工作日内」
-/
def check_c423a8a4710f_38 := remaining .workday 3
theorem rule_c423a8a4710f_38 (used : Nat) :
    (∃ r : Int, check_c423a8a4710f_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_c423a8a4710f_38 .workday 2, check_c423a8a4710f_38 .workday 3, check_c423a8a4710f_38 .workday 4, check_c423a8a4710f_38 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文
第四十七条　违反本条例第二十八条规定，建设单位未按照市名泉保护主管部门提出的措施和要求组织建设和施工，或者未在施工前对位于施工现场的名泉及其毗邻的名泉采取相应的工程保护措施，对泉脉、泉眼、泉渠等附属设施或者对泉水水质造成破坏性影响的，由名泉保护主管部门责令停止违法行为，限期恢复原状，并由综合行政执法部门处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_c423a8a4710f_47 := inBand 10000000 50000000
theorem rule_c423a8a4710f_47 (fen : Nat) :
    check_c423a8a4710f_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_c423a8a4710f_47 9999999, check_c423a8a4710f_47 10000000, check_c423a8a4710f_47 50000000, check_c423a8a4710f_47 50000001) =
    (false, true, true, false) := by decide

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文
第四十八条　违反本条例第十五条第二款、第三十五条规定，有下列违法行为之一的，由综合行政执法部门责令停止违法行为，并按照下列规定给予处罚：
（一）发现新的泉水出露点未及时采取保护措施或者未向名泉保护主管部门报告，致使泉水出露点损毁的，对单位处五万元以上十万元以下罚款；对个人处一千元以上五千元以下罚款；
（二）填埋、占压、损毁名泉泉池、泉渠及其人文景观的，责令限期恢复原状，对单位处三万元以上三十万元以下罚款；对个人处一千元以上五千元以下罚款；
（三）向名泉泉池、泉渠内排放污水的，对单位处二万元以上二十万元以下罚款；其中，排放含热废水或者含病原体的污水的，由生态环境主管部门按照《中华人民共和国生态环境法典》等有关规定执行；
（四）个人向名泉泉池、泉渠内擅自排放、倾倒个人产生的垃圾、污水、污物的，处一百元以上一千元以下罚款；
（五）在名泉泉池、泉渠及沿岸洗澡、清洗车辆、洗涮物品，在指定的泉水游泳场所以外的名泉泉池、泉渠游泳的，可以处一百元以上五百元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_c423a8a4710f_48 := inBand 5000000 10000000
theorem rule_c423a8a4710f_48 (fen : Nat) :
    check_c423a8a4710f_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c423a8a4710f_48 4999999, check_c423a8a4710f_48 5000000, check_c423a8a4710f_48 10000000, check_c423a8a4710f_48 10000001) =
    (false, true, true, false) := by decide

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文
第四十九条　违反本条例第三十五条第一款第三项规定，有下列情形之一的，责令停止违法行为，采取治理措施消除污染，处十万元以上一百万元以下的罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）向名泉泉池、泉渠内排放、倾倒工业废渣的；
（二）向名泉泉池、泉渠内排放、倾倒城镇垃圾或者其他废弃物的。
违反前款第一项规定的，由生态环境主管部门依法予以处罚；违反前款第二项规定的，由综合行政执法部门依法予以处罚。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_c423a8a4710f_49 := inBand 10000000 100000000
theorem rule_c423a8a4710f_49 (fen : Nat) :
    check_c423a8a4710f_49 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_c423a8a4710f_49 9999999, check_c423a8a4710f_49 10000000, check_c423a8a4710f_49 100000000, check_c423a8a4710f_49 100000001) =
    (false, true, true, false) := by decide

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文
第三十四条　市、县（市、区）民政部门应当会同有关部门，每年对辖区内各类地名标志进行检查，发现地名标志有下列情形之一的，应当及时限期整改：
（一）地名标志未使用标准地名或书写不规范的；
（二）地名标志锈蚀破损、字迹模糊不清或残缺不全的；
（三）未按照本办法第三十条规定设置地名标志的。
任一情形 · 「市、县（市、区）民政部门应当会同有关部门，每年对辖区内各类地名标志进行检查，发现地名标志有下列情形之一的，应当及时限期整改：」
-/
def check_d29f06259dff_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d29f06259dff_34 (x1 x2 x3 : Bool) :
    check_d29f06259dff_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d29f06259dff_34, and_assoc]
example : (check_d29f06259dff_34 false false false, check_d29f06259dff_34 false false true, check_d29f06259dff_34 true false false) =
    (false, true, true) := by decide

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文
第六十六条　负责地方性法规实施的单位，应当自制定、修改的地方性法规实施满一年之日起三十日内，向市人民代表大会常务委员会书面报告地方性法规实施情况。
日数余量 · 「自制定、修改的地方性法规实施满一年之日起三十日内」
-/
def check_c6e29f0666d5_66 := remaining .day 30
theorem rule_c6e29f0666d5_66 (used : Nat) :
    (∃ r : Int, check_c6e29f0666d5_66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c6e29f0666d5_66 .day 29, check_c6e29f0666d5_66 .day 30, check_c6e29f0666d5_66 .day 31, check_c6e29f0666d5_66 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第三十三条　按照国家规定需要有关部门审批或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关部门审批或者核准前，应当持书面申请、拟建项目意向方案、现状地形图向城乡规划主管部门申请核发选址意见书。城乡规划主管部门应当自受理之日起十日内审查完毕，并作出是否核发选址意见书的决定。
建设项目审批、核准实行并联审批的，建设单位也可以直接向市、县人民政府确定的受理部门提出申请，由受理部门移交城乡规划主管部门审查办理选址意见书。
日数余量 · 「自受理之日起十日内」
-/
def check_e171b07aa5df_33 := remaining .day 10
theorem rule_e171b07aa5df_33 (used : Nat) :
    (∃ r : Int, check_e171b07aa5df_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e171b07aa5df_33 .day 9, check_e171b07aa5df_33 .day 10, check_e171b07aa5df_33 .day 11, check_e171b07aa5df_33 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第三十四条　以划拨方式提供国有土地使用权的建设项目，在办理划拨土地批准手续前，建设单位应当持下列材料，向城乡规划主管部门申请办理建设用地规划许可证：
（一）书面申请；
（二）建设项目审批、核准或者备案文件；
（三）现状地形图；
（四）涉及土地征收和农用地转用的，应当提交建设用地批准书。
城乡规划主管部门应当自受理之日起二十日内审查完毕，并作出是否核发建设用地规划许可证的决定。
日数余量 · 「自受理之日起二十日内」
-/
def check_e171b07aa5df_34 := remaining .day 20
theorem rule_e171b07aa5df_34 (used : Nat) :
    (∃ r : Int, check_e171b07aa5df_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e171b07aa5df_34 .day 19, check_e171b07aa5df_34 .day 20, check_e171b07aa5df_34 .day 21, check_e171b07aa5df_34 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第三十七条　以出让方式取得国有土地使用权的建设项目，在签订国有土地使用权出让合同后，建设单位应当持书面申请、国有土地使用权出让合同和建设项目审批、核准或者备案文件向城乡规划主管部门申请领取建设用地规划许可证。
城乡规划主管部门应当自受理之日起五日内审查完毕，并作出是否核发建设用地规划许可证的决定。
日数余量 · 「自受理之日起五日内」
-/
def check_e171b07aa5df_37 := remaining .day 5
theorem rule_e171b07aa5df_37 (used : Nat) :
    (∃ r : Int, check_e171b07aa5df_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e171b07aa5df_37 .day 4, check_e171b07aa5df_37 .day 5, check_e171b07aa5df_37 .day 6, check_e171b07aa5df_37 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第四十一条　国有土地使用权划拨、出让后，规划条件未经法定程序批准，不得变更。
建设单位应当按照规划条件进行建设，因地质条件或者其他不可抗力确需变更规划条件的，建设单位应当持建设项目审批、核准或者备案文件、土地使用权属证件、建设用地规划许可证和现状地形图，向城乡规划主管部门提出书面申请。城乡规划主管部门应当自受理之日起二十日内审查完毕，对符合控制性详细规划的，应当重新提出规划条件，及时通报同级国土资源主管部门并依法公布；对不符合控制性详细规划的，不得批准，并书面答复和说明理由。
因国家政策变化、规划调整、实施重大基础设施建设或者生态保护、文物保护等原因，需要变更建设项目所在地块规划条件的，城乡规划主管部门应当会同国土资源主管部门进行论证，征求建设单位意见，拟定该地块规划条件、调整方案和补偿方案，报本级人民政府批准后实施。
变更规划条件的，划拨决定书、国有土地使用权出让合同和建设用地规划许可证应当进行相应变更。
日数余量 · 「自受理之日起二十日内」
-/
def check_e171b07aa5df_41 := remaining .day 20
theorem rule_e171b07aa5df_41 (used : Nat) :
    (∃ r : Int, check_e171b07aa5df_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e171b07aa5df_41 .day 19, check_e171b07aa5df_41 .day 20, check_e171b07aa5df_41 .day 21, check_e171b07aa5df_41 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第四十三条　在城市、县城、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的，建设单位或者个人应当依法取得建设工程规划许可证，需要办理乡村建设规划许可证的除外。
建设工程规划许可证按照下列规定办理：
（一）建设单位或者个人依据规划条件、建设工程规划设计要求，组织有相应资质的设计单位编制建设工程设计方案；已取得建设用地使用权但未按照本条例第三十九条规定取得建设工程规划设计要求的，建设单位或者个人应当向城乡规划主管部门申请领取建设工程规划设计要求。规划建设用地面积五公顷以上的建设项目和需要分期建设的居住类建设项目，还应当编制修建性详细规划，工业、仓储物流、基础设施类建设项目除外。
（二）建设工程设计方案完成后，建设单位或者个人应当向城乡规划主管部门提交下列材料，申请办理建设工程规划许可证：
1．书面申请；
2．建设项目审批、核准或者备案文件；
3．土地使用权属证件。进行道路、管线工程建设的，提交使用土地的证明文件；
4．建设工程设计方案或者建筑方案，需要编制修建性详细规划的建设项目，还应当提交修建性详细规划；
5．法律、法规和建设工程规划设计要求规定应当由有关部门提出的审查意见。
（三）城乡规划主管部门应当自受理之日起二十日内审查完毕，并作出是否核发建设工程规划许可证的决定。
日数余量 · 「自受理之日起二十日内」
-/
def check_e171b07aa5df_43 := remaining .day 20
theorem rule_e171b07aa5df_43 (used : Nat) :
    (∃ r : Int, check_e171b07aa5df_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e171b07aa5df_43 .day 19, check_e171b07aa5df_43 .day 20, check_e171b07aa5df_43 .day 21, check_e171b07aa5df_43 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第四十四条　使用农村集体土地进行乡镇企业、新型农村社区、乡村公共设施和公益事业建设的，建设单位应当持现状地形图、建设工程设计方案、建设项目所在地村（居）民委员会同意建设的书面意见等材料，向镇人民政府或者街道办事处提出申请。镇人民政府或者街道办事处应当自收到材料之日起五日内报市、县城乡规划主管部门，城乡规划主管部门应当在受理之日起十五日内作出是否核发乡村建设规划许可证的决定。
前款规定的建设项目，位于规划城镇建设用地范围内的，不得影响控制性详细规划的实施；位于城市近期建设规划用地范围的，不得批准，但进行危房翻建的除外。
日数余量 · 「自收到材料之日起五日内」
-/
def check_e171b07aa5df_44 := remaining .day 5
theorem rule_e171b07aa5df_44 (used : Nat) :
    (∃ r : Int, check_e171b07aa5df_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e171b07aa5df_44 .day 4, check_e171b07aa5df_44 .day 5, check_e171b07aa5df_44 .day 6, check_e171b07aa5df_44 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第四十五条　申请使用宅基地进行农村村民住宅建设的，宅基地面积和住宅建筑面积应当符合国家、省和本市的有关规定，建筑应当与现状地形、周边环境相协调，并持下列材料向镇人民政府或者街道办事处提出申请：
（一）书面申请；
（二）宅基地使用证明或者房屋权属证明，新申请宅基地的提交户籍证明文件；
（三）建筑方案；
（四）村（居）民委员会同意建设的书面意见。
规划城镇建设用地范围内的农村村民住宅建设，应当符合控制性详细规划和近期建设规划。村庄规划区内的农村村民住宅建设应当符合村庄规划。
经审核符合条件的，由市、县城乡规划主管部门或者其委托的镇人民政府核发乡村建设规划许可证，市城乡规划主管部门也可以委托区人民政府核发乡村建设规划许可证。许可机关应当在受理之日起十五日内作出决定。对新申请宅基地或者改变、扩大原有宅基地面积的，核发乡村建设规划许可证前，许可机关应当书面征求国土资源主管部门的意见。
日数余量 · 「十五日内」
-/
def check_e171b07aa5df_45 := remaining .day 15
theorem rule_e171b07aa5df_45 (used : Nat) :
    (∃ r : Int, check_e171b07aa5df_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e171b07aa5df_45 .day 14, check_e171b07aa5df_45 .day 15, check_e171b07aa5df_45 .day 16, check_e171b07aa5df_45 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第四十七条　在济南市城市古城区内禁止城镇居民私房的新建、改建、扩建。
济南市城市古城区内翻建城镇居民私房，或者在济南市城市古城区以外新建、扩建、改建、翻建城镇居民私房的，应当向城乡规划主管部门提交下列材料，书面申请办理建设工程规划许可证：
（一）新建、扩建房屋的土地使用权属证件；
（二）扩建、改建、翻建房屋的原房产权属证件；
（三）建筑方案；
（四）妥善处理相邻关系的材料。
城乡规划主管部门应当自受理之日起二十日内审查完毕，并作出是否核发建设工程规划许可证的决定。
日数余量 · 「自受理之日起二十日内」
-/
def check_e171b07aa5df_47 := remaining .day 20
theorem rule_e171b07aa5df_47 (used : Nat) :
    (∃ r : Int, check_e171b07aa5df_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e171b07aa5df_47 .day 19, check_e171b07aa5df_47 .day 20, check_e171b07aa5df_47 .day 21, check_e171b07aa5df_47 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第四十八条　临时建设应当严格控制，有下列情形之一的，可以申请临时建设：
（一）因城市建设工程需要建设临时施工用房或者临时售楼用房的；
（二）因城乡公共服务、公共管理、基础设施建设需要进行临时建设的；
（三）在规划建设用地范围内无近期建设计划、已经依法征收的国有储备土地上需要进行临时建设的。
任一情形 · 「临时建设应当严格控制，有下列情形之一的，可以申请临时建设：」
-/
def check_e171b07aa5df_48 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e171b07aa5df_48 (x1 x2 x3 : Bool) :
    check_e171b07aa5df_48 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e171b07aa5df_48, and_assoc]
example : (check_e171b07aa5df_48 false false false, check_e171b07aa5df_48 false false true, check_e171b07aa5df_48 true false false) =
    (false, true, true) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第四十九条　在城市、县城、镇规划区内建设临时建筑物、构筑物的，建设单位或者个人应当持使用土地的证明文件、建设工程设计方案等材料，向城乡规划主管部门书面申请办理临时建设工程规划许可证。
城乡规划主管部门应当自受理之日起二十日内作出是否核发临时建设工程规划许可证的决定，并在核发的临时建设工程规划许可证中注明使用期限。
临时建筑物、构筑物使用期限不得超过二年。确需延长使用期限的，应当在使用期满三十日前，向城乡规划主管部门申请办理延期使用手续。延期不得超过二次，每次延期不得超过一年。临时建筑物、构筑物使用期满，建设单位或者个人应当自行拆除，并清理场地。
日数余量 · 「自受理之日起二十日内」
-/
def check_e171b07aa5df_49 := remaining .day 20
theorem rule_e171b07aa5df_49 (used : Nat) :
    (∃ r : Int, check_e171b07aa5df_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e171b07aa5df_49 .day 19, check_e171b07aa5df_49 .day 20, check_e171b07aa5df_49 .day 21, check_e171b07aa5df_49 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第五十二条　城乡规划主管部门在核发建设工程规划许可证、乡村建设规划许可证前，应当对拟批准的建设项目的修建性详细规划、建设工程设计方案总平面图、建筑方案依法予以公示，公示时间不得少于七日，利害关系人申请听证的，应当依法组织听证；涉及文物保护、名泉保护、重要地块和地标性建筑等重要建设工程的，还应当通过论证会、听证会等方式征求公众意见，并依法公布意见采纳情况。
与规划行政审批事项存在重大利害关系的单位和个人，对前款规定的公示事项有异议的，应当在法律、法规规定的期限内提出；申请听证的，还应当提供利害关系证明材料，城乡规划主管部门应当在规定期限届满之日起七日内作出是否听证的决定，并告知申请人。
日数余量 · 「七日内」
-/
def check_e171b07aa5df_52 := remaining .day 7
theorem rule_e171b07aa5df_52 (used : Nat) :
    (∃ r : Int, check_e171b07aa5df_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e171b07aa5df_52 .day 6, check_e171b07aa5df_52 .day 7, check_e171b07aa5df_52 .day 8, check_e171b07aa5df_52 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第六十五条　建设单位或者个人应当按照建设工程规划许可证或者乡村建设规划许可证的规定组织放线。
建设工程在开工前和建筑基础施工完成后，建设单位或者个人应当分别申请验线。城乡规划主管部门或者其委托的许可实施机关应当自接到书面申请之日起三日内组织现场核验。验线合格的，核发验线确认书；验线不合格的,责令重新放线,并重新组织验线。
日数余量 · 「自接到书面申请之日起三日内」
-/
def check_e171b07aa5df_65 := remaining .day 3
theorem rule_e171b07aa5df_65 (used : Nat) :
    (∃ r : Int, check_e171b07aa5df_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_e171b07aa5df_65 .day 2, check_e171b07aa5df_65 .day 3, check_e171b07aa5df_65 .day 4, check_e171b07aa5df_65 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第六十七条　城乡规划主管部门应当自受理规划核实申请之日起二十日内，根据建设工程规划许可证及附件的规定进行核实，对符合规定的，出具建设工程规划核实证明文件；对不符合规定的，书面提出整改要求；对无法整改或者整改不合格的，出具未通过规划核实的书面意见。
应当进行规划核实的建设工程未经核实或者未通过核实的，建设单位不得组织竣工验收。
独立建设的隐蔽性管线、地下工程覆土前，建设单位应当委托具有相应资质的测绘单位进行竣工测量,在建设工程竣工验收后三个月内向城乡规划主管部门报送测量资料。
日数余量 · 「自受理规划核实申请之日起二十日内」
-/
def check_e171b07aa5df_67 := remaining .day 20
theorem rule_e171b07aa5df_67 (used : Nat) :
    (∃ r : Int, check_e171b07aa5df_67 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e171b07aa5df_67 .day 19, check_e171b07aa5df_67 .day 20, check_e171b07aa5df_67 .day 21, check_e171b07aa5df_67 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第七十九条　城乡规划主管部门、城市管理行政执法部门、国土资源主管部门及相关部门和有关区、镇人民政府应当加强工作协调，实现城乡规划管理信息共享，建立工作联动机制。
城乡规划主管部门应当自核发建设工程规划许可证和乡村建设规划许可证之日起七日内，将许可证的主要内容告知有关区、镇人民政府和城市管理行政执法部门、建设主管部门以及其他与该建设项目有关的部门。
城乡规划主管部门应当自核发通过规划核实的证明之日起七日内，将通过规划核实的建设工程有关情况告知有关区、镇人民政府和城市管理行政执法、房产管理、国土资源以及参加建设项目竣工验收、对项目配套设施等使用实施管理的有关部门。
城乡规划主管部门在对建设工程进行规划验线和规划核实时，发现违反城乡规划管理的行为，应当责令改正；同时告知城市管理行政执法部门依法查处。
城市管理行政执法部门对立案查处情况、作出的行政处罚决定及其执行情况，应当分别自立案之日、决定送达之日和执行完毕之日起七日内告知有关城乡规划主管部门和区、镇人民政府。
城乡规划主管部门对依法立案查处的违法建设项目，在其立案查处后至行政处罚执行完毕前，不得办理任何规划手续，并应当对城市管理行政执法部门查处违法建设行为提供技术支持。
日数余量 · 「自核发建设工程规划许可证和乡村建设规划许可证之日起七日内」
-/
def check_e171b07aa5df_79 := remaining .day 7
theorem rule_e171b07aa5df_79 (used : Nat) :
    (∃ r : Int, check_e171b07aa5df_79 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e171b07aa5df_79 .day 6, check_e171b07aa5df_79 .day 7, check_e171b07aa5df_79 .day 8, check_e171b07aa5df_79 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第八十六条　城乡规划主管部门和城市管理行政执法部门应当设立城乡规划违法行为举报电话和举报信箱，方便公众举报。有关部门应当自接到举报之日起三日内组织核查、处理；对不属于其职责范围内的事项，应当及时移送有关部门并告知举报人。接受举报、受理移交举报的部门，应当为举报人保密。
日数余量 · 「自接到举报之日起三日内」
-/
def check_e171b07aa5df_86 := remaining .day 3
theorem rule_e171b07aa5df_86 (used : Nat) :
    (∃ r : Int, check_e171b07aa5df_86 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_e171b07aa5df_86 .day 2, check_e171b07aa5df_86 .day 3, check_e171b07aa5df_86 .day 4, check_e171b07aa5df_86 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第九十一条　擅自变更已经建成并投入使用的建筑物规划使用性质的，经城乡规划主管部门认定后，由城市管理行政执法部门责令限期改正，处三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_e171b07aa5df_91 := inBand 3000000 10000000
theorem rule_e171b07aa5df_91 (fen : Nat) :
    check_e171b07aa5df_91 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_e171b07aa5df_91 2999999, check_e171b07aa5df_91 3000000, check_e171b07aa5df_91 10000000, check_e171b07aa5df_91 10000001) =
    (false, true, true, false) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第九十二条　独立建设的隐蔽性管线、地下工程竣工后六个月内，未向城乡规划主管部门报送测量资料的，由城市管理行政执法部门责令限期补报；逾期不补报的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_e171b07aa5df_92 := inBand 1000000 5000000
theorem rule_e171b07aa5df_92 (fen : Nat) :
    check_e171b07aa5df_92 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e171b07aa5df_92 999999, check_e171b07aa5df_92 1000000, check_e171b07aa5df_92 5000000, check_e171b07aa5df_92 5000001) =
    (false, true, true, false) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第九十三条　擅自变更规划要求的建筑物、构筑物外立面造型、色彩的，由城市管理行政执法部门责令限期改正；逾期不改正的，处十万元以上二十万元以下的罚款。
不按规划要求设置灯饰、广告、牌匾的，由城市管理行政执法部门责令限期改正；逾期不改正的，处一万元以上十万元以下的罚款。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_e171b07aa5df_93 := inBand 10000000 20000000
theorem rule_e171b07aa5df_93 (fen : Nat) :
    check_e171b07aa5df_93 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_e171b07aa5df_93 9999999, check_e171b07aa5df_93 10000000, check_e171b07aa5df_93 20000000, check_e171b07aa5df_93 20000001) =
    (false, true, true, false) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第九十四条　城市管理行政执法部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，城市管理行政执法部门应当自逾期之日起十五日内向市、县（区）人民政府书面报告，市、县（区）人民政府应当责成城市管理行政执法、城乡规划等有关部门采取查封施工现场、强制拆除违法建设工程等措施。
日数余量 · 「自逾期之日起十五日内」
-/
def check_e171b07aa5df_94 := remaining .day 15
theorem rule_e171b07aa5df_94 (used : Nat) :
    (∃ r : Int, check_e171b07aa5df_94 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e171b07aa5df_94 .day 14, check_e171b07aa5df_94 .day 15, check_e171b07aa5df_94 .day 16, check_e171b07aa5df_94 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第九十八条　本条例自2017年5月1日起施行。
施行日 · 「本条例自2017年5月1日起施行。」
-/
def check_e171b07aa5df_98 := reached 20170501
theorem rule_e171b07aa5df_98 (d : Nat) (h : check_e171b07aa5df_98 d) (later : Nat) (le : d ≤ later) :
    check_e171b07aa5df_98 later := reached_later h le
example : ¬ check_e171b07aa5df_98 20170430 ∧ check_e171b07aa5df_98 20170501 := by
  unfold check_e171b07aa5df_98 reached
  decide

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文
第三十八条　供水企业应当在营业场所公示用水办理程序、服务规范、收费项目和标准，并提供用水量、水价、水费以及相关事项的查询服务，用户对查询结果有异议的，供水企业应当自提出异议之日起三个工作日内予以处理并答复。
工作日数余量 · 「自提出异议之日起三个工作日内」
-/
def check_9af1d8333214_38 := remaining .workday 3
theorem rule_9af1d8333214_38 (used : Nat) :
    (∃ r : Int, check_9af1d8333214_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_9af1d8333214_38 .workday 2, check_9af1d8333214_38 .workday 3, check_9af1d8333214_38 .workday 4, check_9af1d8333214_38 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文
第四十条　用户在收到供水企业发出的催交水费通知后，对水费有异议的，可以自接到水费催交通知之日起七日内向供水企业提出，供水企业应当在七日内答复用户；用户对供水企业不答复或者答复不满意的，可以向供水主管部门投诉。
日数余量 · 「自接到水费催交通知之日起七日内」
-/
def check_9af1d8333214_40 := remaining .day 7
theorem rule_9af1d8333214_40 (used : Nat) :
    (∃ r : Int, check_9af1d8333214_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_9af1d8333214_40 .day 6, check_9af1d8333214_40 .day 7, check_9af1d8333214_40 .day 8, check_9af1d8333214_40 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文
第四十八条　违反本条例规定，未经供水单位同意在城市公共供水管道及附属设施上直接装泵抽水的，由供水主管部门责令停止违法行为，恢复原状或者采取其他补救措施，由综合行政执法部门对单位可以处一万元以上五万元以下罚款，对个人可以处一千元以上一万元以下罚款；拒不改正或者情节严重的，对单位处五万元以上五十万元以下罚款，对个人处一万元以上五万元以下罚款；有违法所得的，没收违法所得；严重影响供水安全的，可在一定时间内停止供水。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9af1d8333214_48 := inBand 100000 1000000
theorem rule_9af1d8333214_48 (fen : Nat) :
    check_9af1d8333214_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9af1d8333214_48 99999, check_9af1d8333214_48 100000, check_9af1d8333214_48 1000000, check_9af1d8333214_48 1000001) =
    (false, true, true, false) := by decide

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文
第十九条　从事城市公共交通经营的，应当依法向交通运输主管部门提出申请。
交通运输主管部门应当自受理申请之日起二十日内，根据运力配置、社会公众出行需求情况作出决定。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_480ef3e46de0_19 := remaining .day 20
theorem rule_480ef3e46de0_19 (used : Nat) :
    (∃ r : Int, check_480ef3e46de0_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_480ef3e46de0_19 .day 19, check_480ef3e46de0_19 .day 20, check_480ef3e46de0_19 .day 21, check_480ef3e46de0_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文
第四十二条　违反本条例规定，公交经营者未经批准擅自停业、歇业的，由交通运输主管部门责令改正，处以三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_480ef3e46de0_42 := inBand 3000000 5000000
theorem rule_480ef3e46de0_42 (fen : Nat) :
    check_480ef3e46de0_42 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_480ef3e46de0_42 2999999, check_480ef3e46de0_42 3000000, check_480ef3e46de0_42 5000000, check_480ef3e46de0_42 5000001) =
    (false, true, true, false) := by decide

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文
第四十三条　违反本条例规定，有下列行为之一的，由交通运输主管部门责令限期改正，处以一万元以上五万元以下罚款：
（一）擅自变更运营线路、站点或者擅自改变班次、运营时间的；
（二）公交车辆未按规定配备消防、逃生设施的。
任一情形 · 「违反本条例规定，有下列行为之一的，由交通运输主管部门责令限期改正，处以一万元以上五万元以下罚款：」
-/
def check_480ef3e46de0_43 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_480ef3e46de0_43 (x1 x2 : Bool) :
    check_480ef3e46de0_43 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_480ef3e46de0_43]
example : (check_480ef3e46de0_43 false false, check_480ef3e46de0_43 false true, check_480ef3e46de0_43 true false) =
    (false, true, true) := by decide

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文
第五十八条　违反本条例规定，有下列行为之一的，责令限期改正；逾期不改正的，由综合行政执法部门处以五十元以上二百元以下罚款：
（一）在临街建筑物的阳台外、门窗外堆放、吊挂杂物或者晾晒衣物、被褥等有碍市容的物品的；
（二）借用临街建（构）筑物或者树木在道路两侧拉绳晾晒物品、拉挂条幅的。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_62465ef20e47_58 := inBand 5000 20000
theorem rule_62465ef20e47_58 (fen : Nat) :
    check_62465ef20e47_58 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_62465ef20e47_58 4999, check_62465ef20e47_58 5000, check_62465ef20e47_58 20000, check_62465ef20e47_58 20001) =
    (false, true, true, false) := by decide

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文
第五十九条　违反本条例规定，有下列行为之一的，责令限期改正；逾期不改正的，由综合行政执法部门处以一百元以上一千元以下罚款：
（一）在建（构）筑物及其附属设施、公共设施以及树木上涂写、刻画的；
（二）违反城市容貌标准，在建筑物外立面或者顶部安装太阳能板、空调外机、防盗网等设施设备的；
（三）在建筑物顶部乱搭、乱放的；
（四）利用建筑物的阳台、门窗发布信息的；
（五）封闭临街建筑物阳台、平台、外走廊超出原建筑设计外沿的；
（六）景观照明设施图案或者灯具残缺损坏未及时修复的；
（七）未按照规定时间启闭景观照明的。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_62465ef20e47_59 := inBand 10000 100000
theorem rule_62465ef20e47_59 (fen : Nat) :
    check_62465ef20e47_59 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_62465ef20e47_59 9999, check_62465ef20e47_59 10000, check_62465ef20e47_59 100000, check_62465ef20e47_59 100001) =
    (false, true, true, false) := by decide

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文
第六十条　违反本条例规定，有下列行为之一的，责令限期改正；逾期不改正的，由综合行政执法部门处以五百元以上五千元以下罚款：
（一）擅自在城市道路两侧或者公共场地堆放物料，搭建建（构）筑物或者其他设施的；
（二）在指定区域和规定时间段内从事经营的临时摊点或者举办的文化商贸活动，经营者或者举办单位没有及时清理产生的垃圾或者污染、损坏路面的；
（三）临街经营业户超出门窗、墙体外立面摆放物品或者从事经营活动的；
（四）擅自在建（构）筑物、公共设施的外立面张贴、吊挂宣传品的；
（五）擅自利用城市道路附属设施、桥梁等张贴宣传品、悬挂条幅的。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_62465ef20e47_60 := inBand 50000 500000
theorem rule_62465ef20e47_60 (fen : Nat) :
    check_62465ef20e47_60 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_62465ef20e47_60 49999, check_62465ef20e47_60 50000, check_62465ef20e47_60 500000, check_62465ef20e47_60 500001) =
    (false, true, true, false) := by decide

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文
第六十一条　违反本条例规定，有下列行为之一的，责令限期改正；逾期不改正的，由综合行政执法部门处以一千元以上一万元以下罚款：
（一）进行道路养护或者挖掘城市道路，施工场地未设置隔离栏，施工机具及材料摆放杂乱无序的；
（二）因施工损坏城市道路及其他公共设施，未按照规定及时修复的。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_62465ef20e47_61 := inBand 100000 1000000
theorem rule_62465ef20e47_61 (fen : Nat) :
    check_62465ef20e47_61 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_62465ef20e47_61 99999, check_62465ef20e47_61 100000, check_62465ef20e47_61 1000000, check_62465ef20e47_61 1000001) =
    (false, true, true, false) := by decide

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文
第四十七条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_ee104240cedd_47 := reached 20260101
theorem rule_ee104240cedd_47 (d : Nat) (h : check_ee104240cedd_47 d) (later : Nat) (le : d ≤ later) :
    check_ee104240cedd_47 later := reached_later h le
example : ¬ check_ee104240cedd_47 20251231 ∧ check_ee104240cedd_47 20260101 := by
  unfold check_ee104240cedd_47 reached
  decide

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文
第三十条　在控制保护区内进行下列施工作业需要申请行政许可的，在依法实施行政许可前，有关行政主管部门应当书面征求城市轨道交通经营单位的意见，城市轨道交通经营单位应当在部门规定的期限内书面答复；不需要申请行政许可的，作业单位或者个人应当在施工前书面征求城市轨道交通经营单位的意见，城市轨道交通经营单位应当在五个工作日内书面答复：
（一）新建、改建、扩建或者拆除建（构）筑物；
（二）挖掘、爆破、地基加固、地面堆载、打井、基坑施工、桩基础施工、钻探、灌浆、喷锚、降水、回灌、地下顶进作业；
（三）敷设或者搭架管线、吊装等架空作业；
（四）取（弃）土、采石挖砂、疏浚河道；
（五）大面积增加或者减少建（构）筑物载荷的作业；
（六）电焊、气焊或者使用明火等具有火灾危险的作业；
（七）其他可能影响城市轨道交通安全的作业活动。
在城市轨道交通控制保护区内实施应急抢险的，作业单位应当及时告知城市轨道交通经营单位。
工作日数余量 · 「五个工作日内」
-/
def check_43b306a64e48_30 := remaining .workday 5
theorem rule_43b306a64e48_30 (used : Nat) :
    (∃ r : Int, check_43b306a64e48_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_43b306a64e48_30 .workday 4, check_43b306a64e48_30 .workday 5, check_43b306a64e48_30 .workday 6, check_43b306a64e48_30 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文
第四十五条　市交通运输主管部门和城市轨道交通经营单位应当分别建立投诉受理处理制度，及时处理乘客投诉，并在七个工作日内将处理结果告知乘客。
工作日数余量 · 「七个工作日内」
-/
def check_43b306a64e48_45 := remaining .workday 7
theorem rule_43b306a64e48_45 (used : Nat) :
    (∃ r : Int, check_43b306a64e48_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_43b306a64e48_45 .workday 6, check_43b306a64e48_45 .workday 7, check_43b306a64e48_45 .workday 8, check_43b306a64e48_45 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文
第五十九条　违反本条例规定，有下列情形之一的，由市交通运输主管部门责令停止施工，恢复原状，消除影响；逾期未改正的，可以对个人处以二千元以上二万元以下罚款，对单位处以一万元以上十万元以下罚款：
（一）在城市轨道交通控制保护区内进行施工活动，未按照城市轨道交通经营单位同意的保护专项方案施工的；
（二）在城市轨道交通控制保护区内进行施工活动，未按规定进行安全评估、专项监测的；
（三）在城市轨道交通控制保护区内进行施工活动，危及或者可能危及城市轨道交通安全，作业单位或者个人未停止作业或者采取补救措施的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_43b306a64e48_59 := inBand 200000 2000000
theorem rule_43b306a64e48_59 (fen : Nat) :
    check_43b306a64e48_59 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_43b306a64e48_59 199999, check_43b306a64e48_59 200000, check_43b306a64e48_59 2000000, check_43b306a64e48_59 2000001) =
    (false, true, true, false) := by decide

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文
第六十条　违反本条例第二十八条、第五十条规定，由城市轨道交通经营单位予以劝阻和制止；对不服从劝阻、制止的，市交通运输主管部门可以对个人处以五百元以上五千元以下罚款，对单位处以三千元以上三万元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_43b306a64e48_60 := inBand 50000 500000
theorem rule_43b306a64e48_60 (fen : Nat) :
    check_43b306a64e48_60 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_43b306a64e48_60 49999, check_43b306a64e48_60 50000, check_43b306a64e48_60 500000, check_43b306a64e48_60 500001) =
    (false, true, true, false) := by decide

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文
第六十一条　违反本条例第四十三条第二款第一项、第二项规定，由城市轨道交通经营单位予以劝阻和制止；对不服从劝阻、制止的，市交通运输主管部门可以对个人处以五十元以上二百元以下罚款，对单位处以二百元以上一千元以下罚款。
违反第三项规定，由城市轨道交通经营单位予以劝阻和制止；对不服从劝阻、制止的，由市交通运输主管部门依据《山东省爱国卫生工作条例》的规定予以处罚。
违反第四项至第十一项规定，由城市轨道交通经营单位予以劝阻和制止；对不服从劝阻、制止的，市交通运输主管部门可以处以警告或者二十元以上一百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_43b306a64e48_61 := inBand 5000 20000
theorem rule_43b306a64e48_61 (fen : Nat) :
    check_43b306a64e48_61 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_43b306a64e48_61 4999, check_43b306a64e48_61 5000, check_43b306a64e48_61 20000, check_43b306a64e48_61 20001) =
    (false, true, true, false) := by decide

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文
第六十二条　违反本条例第五十一条第二款规定，由市交通运输主管部门责令限期改正、消除影响；逾期未改正的，可以对个人处以五百元以上五千元以下罚款，对单位处以三千元以上三万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_43b306a64e48_62 := inBand 50000 500000
theorem rule_43b306a64e48_62 (fen : Nat) :
    check_43b306a64e48_62 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_43b306a64e48_62 49999, check_43b306a64e48_62 50000, check_43b306a64e48_62 500000, check_43b306a64e48_62 500001) =
    (false, true, true, false) := by decide

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文
第六十五条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_43b306a64e48_65 := reached 20231201
theorem rule_43b306a64e48_65 (d : Nat) (h : check_43b306a64e48_65 d) (later : Nat) (le : d ≤ later) :
    check_43b306a64e48_65 later := reached_later h le
example : ¬ check_43b306a64e48_65 20231130 ∧ check_43b306a64e48_65 20231201 := by
  unfold check_43b306a64e48_65 reached
  decide

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文
第四十一条　有下列行为之一的，由供热主管部门责令限期改正，并处以五千元以上五万元以下罚款:
（一）新建或者启用已禁止使用的分散供热燃煤锅炉的；
（二）应当建设集中供用热设施而未建的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_85792f03d51e_41 := inBand 500000 5000000
theorem rule_85792f03d51e_41 (fen : Nat) :
    check_85792f03d51e_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_85792f03d51e_41 499999, check_85792f03d51e_41 500000, check_85792f03d51e_41 5000000, check_85792f03d51e_41 5000001) =
    (false, true, true, false) := by decide

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文
第四十二条　供热单位有下列行为之一的，由供热主管部门责令限期改正，并处以三千元以上三万元以下罚款；有违法所得的，没收违法所得:
（一）供热运行中供热参数、热用户室温合格率和运行事故率不符合国家规定标准的；
（二）未按规定时间供热或擅自缩短供热期的；
（三）发生重大故障未向供热主管部门报告的；
（四）热用户室内温度未达到规定标准的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_85792f03d51e_42 := inBand 300000 3000000
theorem rule_85792f03d51e_42 (fen : Nat) :
    check_85792f03d51e_42 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_85792f03d51e_42 299999, check_85792f03d51e_42 300000, check_85792f03d51e_42 3000000, check_85792f03d51e_42 3000001) =
    (false, true, true, false) := by decide

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文
第四十五条　危害城市集中供热设施安全，有下列行为之一的，由供热主管部门责令限期改正，并处以三千元以上三万元以下罚款:
（一）擅自改装、拆除、迁移城市集中供用热设施的；
（二）工程施工影响城市集中供热设施安全，未采取安全保护措施擅自施工的；
（三）擅自将用热管网与供热管网连接的；
（四）违反本条例第四十条规定的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_85792f03d51e_45 := inBand 300000 3000000
theorem rule_85792f03d51e_45 (fen : Nat) :
    check_85792f03d51e_45 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_85792f03d51e_45 299999, check_85792f03d51e_45 300000, check_85792f03d51e_45 3000000, check_85792f03d51e_45 3000001) =
    (false, true, true, false) := by decide

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文
第十六条　宗教教职人员有下列情形之一的，其所在的宗教团体应到宗教事务部门办理注销备案手续，并以适当方式公告：
（一）被宗教团体依照本宗教的有关规定取消宗教教职人员资格的；
（二）被宗教事务部门依法建议宗教团体取消宗教教职人员资格的；
（三）因自愿放弃、身故或者因其他原因丧失宗教教职人员资格的。
任一情形 · 「宗教教职人员有下列情形之一的，其所在的宗教团体应到宗教事务部门办理注销备案手续，并以适当方式公告：」
-/
def check_4ffb1ac4cf33_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4ffb1ac4cf33_16 (x1 x2 x3 : Bool) :
    check_4ffb1ac4cf33_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4ffb1ac4cf33_16, and_assoc]
example : (check_4ffb1ac4cf33_16 false false false, check_4ffb1ac4cf33_16 false false true, check_4ffb1ac4cf33_16 true false false) =
    (false, true, true) := by decide

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文
第二十五条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_4ffb1ac4cf33_25 := reached 20260101
theorem rule_4ffb1ac4cf33_25 (d : Nat) (h : check_4ffb1ac4cf33_25 d) (later : Nat) (le : d ≤ later) :
    check_4ffb1ac4cf33_25 later := reached_later h le
example : ¬ check_4ffb1ac4cf33_25 20251231 ∧ check_4ffb1ac4cf33_25 20260101 := by
  unfold check_4ffb1ac4cf33_25 reached
  decide

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文
第十五条　在重点保护名录的山体范围内，除依法批准的交通、水利、林业、电力、消防、通信、气象、地震监测、景观游赏等公共服务设施和公共基础设施外，不得进行与生态功能保护无关的生产和开发活动。禁止下列行为：
（一）开山采石、探矿采矿；
（二）挖砂、取土；
（三）新建、扩建坟墓；
（四）对既有建(构)筑物进行改建、扩建；
（五）乱搭乱建建（构）筑物；
（六）毁林开荒、乱砍滥伐林木；
（七）倾倒、堆放城市生活垃圾或者建筑垃圾；
（八）倾倒、堆放、填埋工业固体废物和危险废物；
（九）建设工业固体废物和危险废物集中贮存、处置的设施、场所和生活垃圾填埋场；
（十）法律、法规规定的其他侵占、破坏山体的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_f1add642c296_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_f1add642c296_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_f1add642c296_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_f1add642c296_15, and_assoc]
example : (check_f1add642c296_15 false false false false false false false false false false, check_f1add642c296_15 false false false false false false false false false true, check_f1add642c296_15 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文
第三十三条　违反本办法规定，山体修复治理责任人对破损山体不予修复治理的，由国土资源主管部门责令限期修复治理。逾期不修复治理或者修复治理不符合要求的，由国土资源主管部门组织治理，治理费用由责任人承担，处一万元以上十万元以下罚款；对引发地质灾害不予治理的，处十万元以上五十万元以下罚款。给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_f1add642c296_33 := inBand 1000000 10000000
theorem rule_f1add642c296_33 (fen : Nat) :
    check_f1add642c296_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f1add642c296_33 999999, check_f1add642c296_33 1000000, check_f1add642c296_33 10000000, check_f1add642c296_33 10000001) =
    (false, true, true, false) := by decide

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文
第三十七条　本办法自2018年5月1日起施行。
施行日 · 「本办法自2018年5月1日起施行。」
-/
def check_f1add642c296_37 := reached 20180501
theorem rule_f1add642c296_37 (d : Nat) (h : check_f1add642c296_37 d) (later : Nat) (le : d ≤ later) :
    check_f1add642c296_37 later := reached_later h le
example : ¬ check_f1add642c296_37 20180430 ∧ check_f1add642c296_37 20180501 := by
  unfold check_f1add642c296_37 reached
  decide

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文
第四十三条　对有下列情形之一的，工会或者有关当事人有权向人民政府及其有关部门提出处理请求，或者依法申请劳动争议仲裁、提起诉讼：
（一）拒绝组建工会的；
（二）妨碍工会组织职工通过职工（代表）大会和其他形式依法行使民主权利的；
（三）非法撤销、合并工会组织或者干预工会组织依法独立开展工作的；
（四）妨碍工会参加职工因工伤亡事故以及其他侵犯职工合法权益问题调查处理的；
（五）拒绝进行平等协商、签订集体合同和工资集体协议的；
（六）对依法履行职责的工会工作人员无正当理由调动工作岗位，进行打击报复的；
（七）拒绝向同级工会提供必要的办公场所和设施的；
（八）未按规定支付工会工作人员劳动报酬及保险、福利待遇的；
（九）侵占、挪用和任意调拨工会财产、经费及工会所属企业、事业单位财产的；
（十）侵犯工会及其工作人员和职工其他合法权益的。
任一情形 · 「对有下列情形之一的，工会或者有关当事人有权向人民政府及其有关部门提出处理请求，或者依法申请劳动争议仲裁、提起诉讼：」
-/
def check_8565113714bb_43 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_8565113714bb_43 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_8565113714bb_43 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_8565113714bb_43, and_assoc]
example : (check_8565113714bb_43 false false false false false false false false false false, check_8565113714bb_43 false false false false false false false false false true, check_8565113714bb_43 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文
第三十一条　市政设施主管部门接到建设单位的申请后，对临时占用道路的，应当在十个工作日内作出决定；对挖掘城市道路的，应当在二十个工作日内作出决定。
临时占用或者挖掘城市道路的，应当按照规定的标准缴纳城市道路占用挖掘费。
工作日数余量 · 「二十个工作日内」
-/
def check_1d68ba7b3e30_31 := remaining .workday 20
theorem rule_1d68ba7b3e30_31 (used : Nat) :
    (∃ r : Int, check_1d68ba7b3e30_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_1d68ba7b3e30_31 .workday 19, check_1d68ba7b3e30_31 .workday 20, check_1d68ba7b3e30_31 .workday 21, check_1d68ba7b3e30_31 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文
第三十六条　城市道路管理范围内，任何单位和个人不得有下列行为：
（一）擅自占用、挖掘；
（二）擅自建设建（构）筑物；
（三）履带车、铁轮车或者超重、超高、超长车辆擅自在城市道路上行驶；
（四）机动车在桥梁或者非指定的城市道路上试刹车；
（五）车辆运载的货物拖刮路面；
（六）向路面排放污水或者直接在路面上搅拌砂浆、混凝土；
（七）其他损毁、污染城市道路或者妨碍城市道路正常通行的行为。
禁止行为 · 「城市道路管理范围内，任何单位和个人不得有下列行为：」
-/
def check_1d68ba7b3e30_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1d68ba7b3e30_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1d68ba7b3e30_36 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1d68ba7b3e30_36, and_assoc]
example : (check_1d68ba7b3e30_36 false false false false false false false, check_1d68ba7b3e30_36 false false false false false false true, check_1d68ba7b3e30_36 true false false false false false false) =
    (false, true, true) := by decide

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文
第四十五条　在城市桥涵及其保护范围内，禁止下列行为：
（一）擅自占用城市桥涵；
（二）建设与保护城市桥涵无关的建（构）筑物；
（三）从事危及城市桥涵设施安全的作业；
（四）损坏城市桥涵设施和标识；
（五）擅自在城市桥涵设施上张贴、悬挂、设置广告、标识、宣传品；
（六）擅自在城市桥涵上设置景观照明、园林绿化、交通信号、监控、无线电转发等设施；
（七）其他危害城市桥涵及其附属设施的行为。
禁止行为 · 「在城市桥涵及其保护范围内，禁止下列行为：」
-/
def check_1d68ba7b3e30_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1d68ba7b3e30_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1d68ba7b3e30_45 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1d68ba7b3e30_45, and_assoc]
example : (check_1d68ba7b3e30_45 false false false false false false false, check_1d68ba7b3e30_45 false false false false false false true, check_1d68ba7b3e30_45 true false false false false false false) =
    (false, true, true) := by decide

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文
第七十六条　违反本条例规定，有下列行为之一的，责令限期改正，处二千元以上二万元以下罚款：
（一）损害、围圈或者擅自移动、拆除城市功能照明设施；
（二）擅自在城市功能照明设施的供电线路或者设备上接线用电；
（三）擅自在城市功能照明设施上架设电力、通信、有线电视线（缆）或者安装其他设施；
（四）在城市功能照明设施附近搭设炉灶或者使用其他明火；
（五）在城市功能照明设施上刻划、涂污；
（六）向灯具、检查井、台座内投放污物；
（七）擅自在城市功能照明设施上张贴、悬挂、设置标识、宣传品、广告；
（八）在城市功能照明设施杆塔基础或者地下管线安全地带乱搭乱建、堆放杂物、挖掘取土、倾倒腐蚀性废液（渣）；
（九）其他损坏城市功能照明设施的行为。
任一情形 · 「违反本条例规定，有下列行为之一的，责令限期改正，处二千元以上二万元以下罚款：」
-/
def check_1d68ba7b3e30_76 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_1d68ba7b3e30_76 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_1d68ba7b3e30_76 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_1d68ba7b3e30_76, and_assoc]
example : (check_1d68ba7b3e30_76 false false false false false false false false false, check_1d68ba7b3e30_76 false false false false false false false false true, check_1d68ba7b3e30_76 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文
第十四条　有下列情形之一的，不得设置户外广告：
（一）利用交通安全设施、交通标志、消防设施、消防安全标志、电力设施、通信设施、燃气设施的；
（二）利用行道树或者损毁绿地的；
（三）利用危险建（构）筑物以及其他危险设施，或者可能危及建（构）筑物、设施安全的；
（四）妨碍居民正常生活，损害城市容貌或者建筑物形象的；
（五）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志、无障碍设施正常使用的；
（六）法律、法规、规章规定的其他情形。
任一情形 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_3dd15d4afca7_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3dd15d4afca7_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3dd15d4afca7_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3dd15d4afca7_14, and_assoc]
example : (check_3dd15d4afca7_14 false false false false false false, check_3dd15d4afca7_14 false false false false false true, check_3dd15d4afca7_14 true false false false false false) =
    (false, true, true) := by decide

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文
第二十三条　申请设置大型户外广告许可的，应当向相关行政审批服务部门提交下列材料：
（一）广告载体权属或者取得使用权的证明；
（二）户外广告设置申请表。内容包括：设置地点、数量、性质、设施形式、规格尺寸、期限，载体位置示意图，设施设计图及效果图；
（三）营业执照或者其他证明主体资格合法有效的文件；
（四）具备相应资质的专业设计机构出具的结构设计图、施工说明书和施工结构图等户外广告设施制作说明以及定期安全维护措施；
（五）法律、法规、规章规定的其他材料。
因大型公益活动或者商业展销活动需要设置临时户外广告的，还应当在活动举办日的十个工作日前提交举办活动的批准文件。
涉及到利害关系人的，需提供利害关系人的书面意见。
申请设置具有特殊创新要求的新形式户外广告设施，没有相应技术规范要求的，行政审批服务部门应当将申请材料即时转交市城市管理部门，市城市管理部门应当在十个工作日内会同有关部门完成论证，论证通过后依法办理相关手续。
工作日数余量 · 「十个工作日内」
-/
def check_3dd15d4afca7_23 := remaining .workday 10
theorem rule_3dd15d4afca7_23 (used : Nat) :
    (∃ r : Int, check_3dd15d4afca7_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_3dd15d4afca7_23 .workday 9, check_3dd15d4afca7_23 .workday 10, check_3dd15d4afca7_23 .workday 11, check_3dd15d4afca7_23 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文
第二十四条　行政审批服务部门收到申请材料后，对符合专项规划、设置方案和本条例规定条件的，自受理之日起十个工作日内核发大型户外广告设置许可证；对申请设置临时户外广告符合条件的，自受理之日起五个工作日内核发临时户外广告设置许可证。对不符合条件的不予许可，并自受理之日起五个工作日内向申请人作出书面说明。
行政审批服务部门应当将行政审批信息实时推送至户外广告和牌匾标识管理信息系统，城市管理部门应当即时接收，并启动监督管理程序。
工作日数余量 · 「自受理之日起十个工作日内」
-/
def check_3dd15d4afca7_24 := remaining .workday 10
theorem rule_3dd15d4afca7_24 (used : Nat) :
    (∃ r : Int, check_3dd15d4afca7_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_3dd15d4afca7_24 .workday 9, check_3dd15d4afca7_24 .workday 10, check_3dd15d4afca7_24 .workday 11, check_3dd15d4afca7_24 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文
第二十六条　大型户外广告许可期限届满，需要继续设置的，应当于期限届满三十日前向原审批机关申请延续，审批机关应当在期限届满前作出是否准予延续的决定，逾期未作出决定的，视为准予延续；期满后不再设置或者申请延续未获得批准的，应当于许可期限届满之日起七个工作日内自行拆除户外广告相关设施。临时户外广告在设置期限届满后，设置人应当在三个工作日内予以拆除。
转让大型户外广告设置许可的，转让双方应当持转让申请、大型户外广告设置许可证、转让协议、主体资格证明等资料，向行政审批服务部门办理变更登记手续，未经许可不得擅自转让。
工作日数余量 · 「七个工作日内」
-/
def check_3dd15d4afca7_26 := remaining .workday 7
theorem rule_3dd15d4afca7_26 (used : Nat) :
    (∃ r : Int, check_3dd15d4afca7_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_3dd15d4afca7_26 .workday 6, check_3dd15d4afca7_26 .workday 7, check_3dd15d4afca7_26 .workday 8, check_3dd15d4afca7_26 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文
第二十八条　设置非大型户外广告的，设置人应当自设置之日起十个工作日内向户外广告和牌匾标识管理信息系统明示具体位置、昼夜实景图、尺寸规格、结构形式、设置人信息等。
工作日数余量 · 「自设置之日起十个工作日内」
-/
def check_3dd15d4afca7_28 := remaining .workday 10
theorem rule_3dd15d4afca7_28 (used : Nat) :
    (∃ r : Int, check_3dd15d4afca7_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_3dd15d4afca7_28 .workday 9, check_3dd15d4afca7_28 .workday 10, check_3dd15d4afca7_28 .workday 11, check_3dd15d4afca7_28 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文
第三十六条　市、区县人民政府征用商业广告设施发布公益广告的，应当依法给予补偿。
公益广告发布活动结束后，公益广告发布单位应当于三个工作日内恢复原状，不能恢复原状造成损失的依法予以赔偿。
工作日数余量 · 「三个工作日内」
-/
def check_3dd15d4afca7_36 := remaining .workday 3
theorem rule_3dd15d4afca7_36 (used : Nat) :
    (∃ r : Int, check_3dd15d4afca7_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_3dd15d4afca7_36 .workday 2, check_3dd15d4afca7_36 .workday 3, check_3dd15d4afca7_36 .workday 4, check_3dd15d4afca7_36 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文
第四十二条　违反本条例第二十条规定，未取得许可擅自设置大型户外广告的，由综合行政执法部门责令其停止违法行为，限期清理、拆除或者采取其他补救措施；逾期不拆除的，处五万元以上五十万元以下罚款。
违反本条例第二十七条第一款规定，设置人未按照户外广告设置许可证载明的内容设置的，由综合行政执法部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
违反本条例第十九条第一款规定，未按照专项规划、设置方案设置非大型户外广告的，由综合行政执法部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_3dd15d4afca7_42 := inBand 5000000 50000000
theorem rule_3dd15d4afca7_42 (fen : Nat) :
    check_3dd15d4afca7_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_3dd15d4afca7_42 4999999, check_3dd15d4afca7_42 5000000, check_3dd15d4afca7_42 50000000, check_3dd15d4afca7_42 50000001) =
    (false, true, true, false) := by decide

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文
第四十三条　违反本条例第二十六条第一款、第四十条规定，户外广告设置人未在规定期限内自行拆除户外广告相关设施的，由综合行政执法部门责令限期拆除；逾期不拆除的，处二万元以上十万元以下罚款。临时户外广告设置人未在规定期限内自行拆除户外广告相关设施的，由综合行政执法部门责令限期拆除；逾期不拆除的，处一千元以上五千元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_3dd15d4afca7_43 := inBand 2000000 10000000
theorem rule_3dd15d4afca7_43 (fen : Nat) :
    check_3dd15d4afca7_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_3dd15d4afca7_43 1999999, check_3dd15d4afca7_43 2000000, check_3dd15d4afca7_43 10000000, check_3dd15d4afca7_43 10000001) =
    (false, true, true, false) := by decide

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文
第四十四条　违反本条例第三十一条第一款、第三款规定设置牌匾标识的，由综合行政执法部门责令限期拆除；逾期不拆除的，对店招牌匾设置人处一千元以上一万元以下罚款，对楼宇标识设置人处二万元以上十万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_3dd15d4afca7_44 := inBand 100000 1000000
theorem rule_3dd15d4afca7_44 (fen : Nat) :
    check_3dd15d4afca7_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_3dd15d4afca7_44 99999, check_3dd15d4afca7_44 100000, check_3dd15d4afca7_44 1000000, check_3dd15d4afca7_44 1000001) =
    (false, true, true, false) := by decide

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文
第四十九条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_3dd15d4afca7_49 := reached 20260701
theorem rule_3dd15d4afca7_49 (d : Nat) (h : check_3dd15d4afca7_49 d) (later : Nat) (le : d ≤ later) :
    check_3dd15d4afca7_49 later := reached_later h le
example : ¬ check_3dd15d4afca7_49 20260630 ∧ check_3dd15d4afca7_49 20260701 := by
  unfold check_3dd15d4afca7_49 reached
  decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第十五条　办理房屋登记时，遇有因历史原因可能产生权属争议或者原始档案材料缺失等情况的，房屋登记机构应当就登记申请事项进行公告。公告应当在房屋坐落位置张贴并在公开发行的报纸上刊登。
利害关系人可以在公告后六十日内，向房屋登记机构提出书面异议和有关证据，房屋登记机构应当将异议情况告知申请人。申请人无证据证明异议不成立的，房屋登记机构不予登记。逾期未提出异议或者异议不成立的,房屋登记机构应当予以登记。
日数余量 · 「六十日内」
-/
def check_94a182d77e32_15 := remaining .day 60
theorem rule_94a182d77e32_15 (used : Nat) :
    (∃ r : Int, check_94a182d77e32_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_94a182d77e32_15 .day 59, check_94a182d77e32_15 .day 60, check_94a182d77e32_15 .day 61, check_94a182d77e32_15 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第十六条　申请房屋登记，有下列情形之一的，房屋登记机构不予登记：
（一）违法建设的房屋；
（二）临时建筑；
（三）房屋权属有争议的；
（四）申请人不能提供有效的房屋权属证明材料的；
（五）申请登记事项与房屋登记簿记载冲突的；
（六）因依法查封、扣押、冻结等被限制房屋权利的；
（七）申请人不具备申请主体资格的；
（八）法律、法规规定的其他情形。
任一情形 · 「申请房屋登记，有下列情形之一的，房屋登记机构不予登记：」
-/
def check_94a182d77e32_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_94a182d77e32_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_94a182d77e32_16 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_94a182d77e32_16, and_assoc]
example : (check_94a182d77e32_16 false false false false false false false false, check_94a182d77e32_16 false false false false false false false true, check_94a182d77e32_16 true false false false false false false false) =
    (false, true, true) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第二十四条　有下列情形之一的，房屋登记机构应当撤销房屋登记并记载于房屋登记簿：
（一）当事人隐瞒真实情况或者提交虚假材料获取房屋登记的；
（二）取得房屋权利的来源依据被依法撤销的；
（三）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，房屋登记机构应当撤销房屋登记并记载于房屋登记簿：」
-/
def check_94a182d77e32_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_94a182d77e32_24 (x1 x2 x3 : Bool) :
    check_94a182d77e32_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_94a182d77e32_24, and_assoc]
example : (check_94a182d77e32_24 false false false, check_94a182d77e32_24 false false true, check_94a182d77e32_24 true false false) =
    (false, true, true) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第二十五条　房屋登记机构撤销房屋登记的，应当作出书面决定，并自作出决定之日起十日内直接送达或者邮寄送达原权利人。原权利人收到决定后，应当交回房屋所有权证、房屋他项权证或者登记证明。
因原权利人下落不明或者拒绝接受书面决定的，房屋登记机构可以采取公告的方式送达。
撤销房屋登记的书面决定和公告应当明确交回房屋所有权证、房屋他项权证或者登记证明的期限。逾期不交回的，房屋登记机构应当公告作废。
日数余量 · 「自作出决定之日起十日内」
-/
def check_94a182d77e32_25 := remaining .day 10
theorem rule_94a182d77e32_25 (used : Nat) :
    (∃ r : Int, check_94a182d77e32_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_94a182d77e32_25 .day 9, check_94a182d77e32_25 .day 10, check_94a182d77e32_25 .day 11, check_94a182d77e32_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第二十九条　房屋登记机构应当自受理申请之日起三十个工作日内，对符合登记条件的，将申请登记事项记载于房屋登记簿，并向申请人颁发房屋所有权证。
对依法属于全体业主共有的公共场所、公用设施和物业服务用房等房屋，房屋登记机构只在房屋登记簿上予以记载，不颁发房屋所有权证。
工作日数余量 · 「自受理申请之日起三十个工作日内」
-/
def check_94a182d77e32_29 := remaining .workday 30
theorem rule_94a182d77e32_29 (used : Nat) :
    (∃ r : Int, check_94a182d77e32_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_94a182d77e32_29 .workday 29, check_94a182d77e32_29 .workday 30, check_94a182d77e32_29 .workday 31, check_94a182d77e32_29 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第三十四条　房屋登记机构应当自受理申请之日起三十个工作日内，对符合登记条件的，将申请转移事项记载于房屋登记簿，注销原房屋所有权证，并向取得房屋所有权的权利人颁发房屋所有权证。
工作日数余量 · 「自受理申请之日起三十个工作日内」
-/
def check_94a182d77e32_34 := remaining .workday 30
theorem rule_94a182d77e32_34 (used : Nat) :
    (∃ r : Int, check_94a182d77e32_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_94a182d77e32_34 .workday 29, check_94a182d77e32_34 .workday 30, check_94a182d77e32_34 .workday 31, check_94a182d77e32_34 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第三十六条　经登记的房屋有下列情形之一，但不发生房屋所有权转移的，权利人应当申请房屋所有权变更登记：
（一）房屋所有权人姓名或者名称改变的；
（二）同一房屋所有权人分割、合并房屋的；
（三）房屋翻建、改建、扩建或者房屋部分拆除、焚毁、倒塌致使房屋面积增加或者减少的；
（四）房屋坐落的街道、门牌号发生改变的；
（五）法律、法规规定的其他情形。
任一情形 · 「经登记的房屋有下列情形之一，但不发生房屋所有权转移的，权利人应当申请房屋所有权变更登记：」
-/
def check_94a182d77e32_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_94a182d77e32_36 (x1 x2 x3 x4 x5 : Bool) :
    check_94a182d77e32_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_94a182d77e32_36, and_assoc]
example : (check_94a182d77e32_36 false false false false false, check_94a182d77e32_36 false false false false true, check_94a182d77e32_36 true false false false false) =
    (false, true, true) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第三十八条　房屋登记机构应当自受理申请之日起三十个工作日内，对符合登记条件的，将申请变更事项记载于房屋登记簿，并向权利人换发房屋所有权证。
工作日数余量 · 「自受理申请之日起三十个工作日内」
-/
def check_94a182d77e32_38 := remaining .workday 30
theorem rule_94a182d77e32_38 (used : Nat) :
    (∃ r : Int, check_94a182d77e32_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_94a182d77e32_38 .workday 29, check_94a182d77e32_38 .workday 30, check_94a182d77e32_38 .workday 31, check_94a182d77e32_38 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第四十二条　因房屋拆迁申请注销登记的，拆迁人应当自与被拆迁人签订房屋拆迁补偿协议之日起三十日内，持拆迁许可证、被拆迁人出具的代为申请房屋注销登记的委托书和房屋所有权证申请办理。
日数余量 · 「自与被拆迁人签订房屋拆迁补偿协议之日起三十日内」
-/
def check_94a182d77e32_42 := remaining .day 30
theorem rule_94a182d77e32_42 (used : Nat) :
    (∃ r : Int, check_94a182d77e32_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_94a182d77e32_42 .day 29, check_94a182d77e32_42 .day 30, check_94a182d77e32_42 .day 31, check_94a182d77e32_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第四十三条　房屋登记机构应当自受理申请之日起三十个工作日内，对符合登记条件的，将申请注销事项记载于房屋登记簿，并注销房屋所有权证。
工作日数余量 · 「自受理申请之日起三十个工作日内」
-/
def check_94a182d77e32_43 := remaining .workday 30
theorem rule_94a182d77e32_43 (used : Nat) :
    (∃ r : Int, check_94a182d77e32_43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_94a182d77e32_43 .workday 29, check_94a182d77e32_43 .workday 30, check_94a182d77e32_43 .workday 31, check_94a182d77e32_43 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第五十条　房屋登记机构应当自受理抵押权登记申请之日起十个工作日内，对符合登记条件的，将申请登记事项记载于房屋登记簿并向抵押权人颁发房屋他项权证或者抵押登记证明。
工作日数余量 · 「自受理抵押权登记申请之日起十个工作日内」
-/
def check_94a182d77e32_50 := remaining .workday 10
theorem rule_94a182d77e32_50 (used : Nat) :
    (∃ r : Int, check_94a182d77e32_50 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_94a182d77e32_50 .workday 9, check_94a182d77e32_50 .workday 10, check_94a182d77e32_50 .workday 11, check_94a182d77e32_50 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第五十五条　有下列情形之一的，抵押人和抵押权人应当申请抵押权注销登记：
（一）主债权消灭；
（二）抵押权已经实现；
（三）抵押权人放弃抵押权；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，抵押人和抵押权人应当申请抵押权注销登记：」
-/
def check_94a182d77e32_55 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_94a182d77e32_55 (x1 x2 x3 x4 : Bool) :
    check_94a182d77e32_55 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_94a182d77e32_55, and_assoc]
example : (check_94a182d77e32_55 false false false false, check_94a182d77e32_55 false false false true, check_94a182d77e32_55 true false false false) =
    (false, true, true) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第五十七条　房屋登记机构应当自受理抵押权变更、转移或者注销登记申请之日起十个工作日内，对符合登记条件的，将申请登记事项记载于房屋登记簿。抵押权变更登记、转移登记的，颁发房屋他项权证或者抵押登记证明；抵押权注销登记的，注销房屋他项权证或者抵押登记证明。
工作日数余量 · 「自受理抵押权变更、转移或者注销登记申请之日起十个工作日内」
-/
def check_94a182d77e32_57 := remaining .workday 10
theorem rule_94a182d77e32_57 (used : Nat) :
    (∃ r : Int, check_94a182d77e32_57 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_94a182d77e32_57 .workday 9, check_94a182d77e32_57 .workday 10, check_94a182d77e32_57 .workday 11, check_94a182d77e32_57 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第六十七条　房屋登记机构应当自受理申请之日起十个工作日内，对符合登记条件的，将申请登记事项记载于房屋登记簿，并颁发或者注销房屋他项权证或者抵押登记证明。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_94a182d77e32_67 := remaining .workday 10
theorem rule_94a182d77e32_67 (used : Nat) :
    (∃ r : Int, check_94a182d77e32_67 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_94a182d77e32_67 .workday 9, check_94a182d77e32_67 .workday 10, check_94a182d77e32_67 .workday 11, check_94a182d77e32_67 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第七十八条　房屋登记机构应当自受理申请之日起十个工作日内，将申请更正事项记载于房屋登记簿，并向权利人换发房屋所有权证、房屋他项权证或者登记证明。
对申请异议登记的，房屋登记机构应当自受理申请之日起一个工作日内，将申请异议事项记载于房屋登记簿。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_94a182d77e32_78 := remaining .workday 10
theorem rule_94a182d77e32_78 (used : Nat) :
    (∃ r : Int, check_94a182d77e32_78 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_94a182d77e32_78 .workday 9, check_94a182d77e32_78 .workday 10, check_94a182d77e32_78 .workday 11, check_94a182d77e32_78 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第七十九条　异议登记后，申请人在异议登记之日起十五日内不起诉，异议登记失效。
日数余量 · 「十五日内」
-/
def check_94a182d77e32_79 := remaining .day 15
theorem rule_94a182d77e32_79 (used : Nat) :
    (∃ r : Int, check_94a182d77e32_79 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_94a182d77e32_79 .day 14, check_94a182d77e32_79 .day 15, check_94a182d77e32_79 .day 16, check_94a182d77e32_79 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文
第六十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_bc4d8377eac5_60 := reached 20250101
theorem rule_bc4d8377eac5_60 (d : Nat) (h : check_bc4d8377eac5_60 d) (later : Nat) (le : d ≤ later) :
    check_bc4d8377eac5_60 later := reached_later h le
example : ¬ check_bc4d8377eac5_60 20241231 ∧ check_bc4d8377eac5_60 20250101 := by
  unfold check_bc4d8377eac5_60 reached
  decide

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文
第十六条　公安机关办理初始登记，应当对养犬人饲养的犬只和提交的材料进行审查。符合规定的，应当进行登记，建立养犬管理电子档案，并向养犬人发放养犬登记证、号牌，由委托的诊疗机构为犬只植入电子标签。不符合规定的，应当书面说明理由；饲养犬只不符合规定的，应当告知养犬人十日内将犬只自行妥善处理或者送交犬只收容留检场所。
电子标签应当载有养犬人姓名或者名称、联系方式、养犬地点、犬只编号、注射狂犬病疫苗的时间等信息。养犬号牌毁损或者遗失的，养犬人应当在十五日内补办。
日数余量 · 「十五日内」
-/
def check_d8558067ceb3_16 := remaining .day 15
theorem rule_d8558067ceb3_16 (used : Nat) :
    (∃ r : Int, check_d8558067ceb3_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d8558067ceb3_16 .day 14, check_d8558067ceb3_16 .day 15, check_d8558067ceb3_16 .day 16, check_d8558067ceb3_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文
第十八条　养犬人地址、联系方式等变更的，犬只转让、赠与、遗失、死亡或者迁出本市的，养犬人应当在十五日内持养犬登记证以及相关材料办理登记变更、注销手续。
放弃饲养犬只且无法自行妥善处置的，应当将犬只送交收容留检场所，并办理登记注销手续。
日数余量 · 「十五日内」
-/
def check_d8558067ceb3_18 := remaining .day 15
theorem rule_d8558067ceb3_18 (used : Nat) :
    (∃ r : Int, check_d8558067ceb3_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d8558067ceb3_18 .day 14, check_d8558067ceb3_18 .day 15, check_d8558067ceb3_18 .day 16, check_d8558067ceb3_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文
第四十三条　违反本条例规定，有下列行为之一的，由公安机关按照下列规定予以处罚：
（一）违反第十一条规定个人在重点管理区饲养多于规定数量的犬只或者饲养大型犬、烈性犬的，违反第十二条规定在禁止的公共区域范围内养犬的，责令限期改正，处一千元以上五千元以下罚款；逾期不改正的，没收犬只。
（二）违反第十三条第三款、第十九条第一款规定未办理养犬初始登记或者年度登记的，责令限期改正，对单位处五千元以上二万元以下罚款，对个人处一千元以上五千元以下罚款；逾期不改正的，没收犬只。
（三）违反第十八条规定未办理养犬登记变更、注销手续的，责令限期改正；逾期不改正的，对单位处二千元罚款，对个人处二百元罚款。
（四）违反第二十二条规定虐待、遗弃犬只的，对单位处五千元以上五万元以下罚款；对个人处二千元以上二万元以下罚款。放任、驱使犬只恐吓或者伤害他人的，依照《中华人民共和国治安管理处罚法》有关规定处罚；涉嫌犯罪的，依法追究刑事责任。
（五）违反第十九条第二款、第二十三条第一款、第二十六条第（一）（三）（五）（六）（七）项、第二十七条规定的，处以警告，可以处五十元以上二百元以下罚款；拒不改正的，处二百元以上五百元以下罚款。干扰他人正常生活的，依照《中华人民共和国治安管理处罚法》有关规定处罚。
（六）违反第二十二条第（一）项规定未采取有效措施制止犬吠，干扰他人正常生活的，按照《山东省环境噪声污染防治条例》有关规定处罚。
（七）违反第二十八条规定，养犬人隐匿、转移伤人犬只的，可以暂扣犬只，处二千元以上一万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_d8558067ceb3_43 := inBand 500000 2000000
theorem rule_d8558067ceb3_43 (fen : Nat) :
    check_d8558067ceb3_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_d8558067ceb3_43 499999, check_d8558067ceb3_43 500000, check_d8558067ceb3_43 2000000, check_d8558067ceb3_43 2000001) =
    (false, true, true, false) := by decide

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文
第四十四条　违反本条例规定，有下列行为之一的，由农业农村部门或者综合行政执法部门按照下列规定予以处罚：
（一）违反第十三条第二款规定未对犬只定期进行狂犬病免疫的，责令限期改正，可以处二百元以上一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村部门委托动物诊疗机构代为处理，所需费用由养犬人承担。
（二）违反第三十条、第三十四条规定对病死犬只未进行无害化处理或者随意弃置的，责令改正，处三千元以上三万元以下罚款；情节严重的，对单位责令停业整顿，并处三万元以上十万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_d8558067ceb3_44 := inBand 20000 100000
theorem rule_d8558067ceb3_44 (fen : Nat) :
    check_d8558067ceb3_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_d8558067ceb3_44 19999, check_d8558067ceb3_44 20000, check_d8558067ceb3_44 100000, check_d8558067ceb3_44 100001) =
    (false, true, true, false) := by decide

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文
第四十五条　  违反第二十六条第（四）项规定未及时清除犬粪的，由综合行政执法部门责令改正，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_d8558067ceb3_45 := inBand 20000 50000
theorem rule_d8558067ceb3_45 (fen : Nat) :
    check_d8558067ceb3_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_d8558067ceb3_45 19999, check_d8558067ceb3_45 20000, check_d8558067ceb3_45 50000, check_d8558067ceb3_45 50001) =
    (false, true, true, false) := by decide

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文
第三十八条　有本条例第十八条第九项行为，在山体保护范围内私自开荒种地的，由城市管理行政执法部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_4a785150e67e_38 := inBand 200000 1000000
theorem rule_4a785150e67e_38 (fen : Nat) :
    check_4a785150e67e_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_4a785150e67e_38 199999, check_4a785150e67e_38 200000, check_4a785150e67e_38 1000000, check_4a785150e67e_38 1000001) =
    (false, true, true, false) := by decide

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文
第三十九条　有本条例第十八条第十项行为，在住宅小区楼道、绿地等共用部位乱堆杂物，私自种植蔬菜等农作物或者其他植物，经劝阻制止无效的，由城市管理行政执法部门给予警告，责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_4a785150e67e_39 := inBand 200000 1000000
theorem rule_4a785150e67e_39 (fen : Nat) :
    check_4a785150e67e_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_4a785150e67e_39 199999, check_4a785150e67e_39 200000, check_4a785150e67e_39 1000000, check_4a785150e67e_39 1000001) =
    (false, true, true, false) := by decide

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文
第四十七条　本条例自2019年3月1日起施行。
施行日 · 「本条例自2019年3月1日起施行。」
-/
def check_4a785150e67e_47 := reached 20190301
theorem rule_4a785150e67e_47 (d : Nat) (h : check_4a785150e67e_47 d) (later : Nat) (le : d ≤ later) :
    check_4a785150e67e_47 later := reached_later h le
example : ¬ check_4a785150e67e_47 20190228 ∧ check_4a785150e67e_47 20190301 := by
  unfold check_4a785150e67e_47 reached
  decide

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文
第六条　对尚未核定公布为文物保护单位的不可移动文物，县级文物行政管理部门应当自收到文物考古机构出具的不可移动文物确认报告之日起三十日内予以登记、向社会公布，并向市文物行政主管部门备案；逾期未登记、公布的，市文物行政主管部门应当责令其在七日内登记、公布；在限期内仍未登记、公布的，由市文物行政主管部门在七日内代为登记、公布。
登记、公布的内容应当包括该不可移动文物的名称、类别、位置和占地范围等事项。
日数余量 · 「自收到文物考古机构出具的不可移动文物确认报告之日起三十日内」
-/
def check_6c4074b13540_6 := remaining .day 30
theorem rule_6c4074b13540_6 (used : Nat) :
    (∃ r : Int, check_6c4074b13540_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6c4074b13540_6 .day 29, check_6c4074b13540_6 .day 30, check_6c4074b13540_6 .day 31, check_6c4074b13540_6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文
第九条　县级文物行政管理部门应当自公布之日起三十日内向国有不可移动文物使用人、非国有不可移动文物的所有人发出保护文物通知书，明确文物保护的有关事项及其权利义务，并向市文物行政主管部门备案。
日数余量 · 「自公布之日起三十日内」
-/
def check_6c4074b13540_9 := remaining .day 30
theorem rule_6c4074b13540_9 (used : Nat) :
    (∃ r : Int, check_6c4074b13540_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6c4074b13540_9 .day 29, check_6c4074b13540_9 .day 30, check_6c4074b13540_9 .day 31, check_6c4074b13540_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文
第二十一条　在地下文物保护区内进行建设工程，建设单位应当在取得建设用地规划许可证后，向市文物行政主管部门提出考古勘探发掘书面申请。市文物行政主管部门应当自接到申请之日起二十日内组织考古调查勘探发掘单位进行调查勘探发掘，并出具考古勘探发掘意见书。但因情况特殊无法如期完成调查勘探发掘时，考古调查勘探发掘单位应当向市文物行政主管部门申请办理延期手续。
市规划行政主管部门应当在接到考古勘探发掘意见书后决定是否向建设单位核发建设工程规划许可证。
日数余量 · 「自接到申请之日起二十日内」
-/
def check_6c4074b13540_21 := remaining .day 20
theorem rule_6c4074b13540_21 (used : Nat) :
    (∃ r : Int, check_6c4074b13540_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_6c4074b13540_21 .day 19, check_6c4074b13540_21 .day 20, check_6c4074b13540_21 .day 21, check_6c4074b13540_21 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文
第三十一条　违反本规定有下列行为之一的，根据有关法律、法规的规定给予处理：
（一）将非国有不可移动文物转让或者抵押给外国人的；
（二）擅自在文物保护单位的保护范围内进行建设工程或者爆破、钻探、挖掘等作业的；
（三）未在规定期限内移交文物保护工程竣工验收资料的；
（四）擅自迁移、拆除不可移动文物的；
（五）哄抢、私分、藏匿国有文物的；
（六）建窑、取土、挖渠、开山、采石、凿井、开矿、毁林、开荒、深翻土地及其他危害文物安全行为的。
任一情形 · 「违反本规定有下列行为之一的，根据有关法律、法规的规定给予处理：」
-/
def check_6c4074b13540_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6c4074b13540_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6c4074b13540_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6c4074b13540_31, and_assoc]
example : (check_6c4074b13540_31 false false false false false false, check_6c4074b13540_31 false false false false false true, check_6c4074b13540_31 true false false false false false) =
    (false, true, true) := by decide

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文
第三十二条　违反本规定有下列行为之一的，由文物行政管理部门给予处罚：
（一）在文物保护单位的保护范围和登记的不可移动文物的占地范围内，存放易燃、易爆、有毒、放射性、腐蚀性等可能危害文物安全物品的，处以一千元以上五千元以下罚款；
（二）擅自在登记的不可移动文物的占地范围内进行建设工程或者爆破、钻探、挖掘等作业的，处以三万元以上三十万元以下罚款；
（三）在地下文物保护区内未经考古调查、勘探、发掘擅自进行工程建设的，处以二万元以上十万元以下罚款。
违反本规定，造成文物灭失、损毁的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_6c4074b13540_32 := inBand 100000 500000
theorem rule_6c4074b13540_32 (fen : Nat) :
    check_6c4074b13540_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6c4074b13540_32 99999, check_6c4074b13540_32 100000, check_6c4074b13540_32 500000, check_6c4074b13540_32 500001) =
    (false, true, true, false) := by decide

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文
第四十三条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_556720ee47d8_43 := reached 20260901
theorem rule_556720ee47d8_43 (d : Nat) (h : check_556720ee47d8_43 d) (later : Nat) (le : d ≤ later) :
    check_556720ee47d8_43 later := reached_later h le
example : ¬ check_556720ee47d8_43 20260831 ∧ check_556720ee47d8_43 20260901 := by
  unfold check_556720ee47d8_43 reached
  decide

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文
第三十三条　违反本条例规定，依法应当编制水土保持方案的生产建设项目，未编制水土保持方案或者编制的水土保持方案未经批准而开工建设的，由水行政主管部门责令停止违法行为，限期补办手续；逾期未补办手续的，处五万元以上五十万元以下的罚款；对生产建设单位直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_3c9b7394c1ce_33 := inBand 5000000 50000000
theorem rule_3c9b7394c1ce_33 (fen : Nat) :
    check_3c9b7394c1ce_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_3c9b7394c1ce_33 4999999, check_3c9b7394c1ce_33 5000000, check_3c9b7394c1ce_33 50000000, check_3c9b7394c1ce_33 50000001) =
    (false, true, true, false) := by decide

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文
第二十二条　违反本办法第十一条规定，在开发利用荒山、荒沟、荒丘、荒滩中造成水土流失不进行治理的，由县（市、区）水行政主管部门责令其限期治理，并可处一千元以上一万元以下的罚款。
罚款由县级以上人民政府授权水行政主管部门按照本办法规定执行。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_6dd2040e348e_22 := inBand 100000 1000000
theorem rule_6dd2040e348e_22 (fen : Nat) :
    check_6dd2040e348e_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6dd2040e348e_22 99999, check_6dd2040e348e_22 100000, check_6dd2040e348e_22 1000000, check_6dd2040e348e_22 1000001) =
    (false, true, true, false) := by decide

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文
第二十七条　违反本办法第十九条规定，对在开发建设和生产过程中造成水土流失既不进行治理又不缴纳水土流失防治费的，由当地水行政主管部门责令限期治理，并可处以一千元以上一万元以下的罚款，情节严重的，报请同级人民政府批准，责令停业治理。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_6dd2040e348e_27 := inBand 100000 1000000
theorem rule_6dd2040e348e_27 (fen : Nat) :
    check_6dd2040e348e_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6dd2040e348e_27 99999, check_6dd2040e348e_27 100000, check_6dd2040e348e_27 1000000, check_6dd2040e348e_27 1000001) =
    (false, true, true, false) := by decide

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文
第二十九条　取水许可审批部门应当在受理取水申请后二十日内作出决定。批准的，签发申请批准文件；不批准的，书面说明原因。
日数余量 · 「二十日内」
-/
def check_c2dd07cbd482_29 := remaining .day 20
theorem rule_c2dd07cbd482_29 (used : Nat) :
    (∃ r : Int, check_c2dd07cbd482_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_c2dd07cbd482_29 .day 19, check_c2dd07cbd482_29 .day 20, check_c2dd07cbd482_29 .day 21, check_c2dd07cbd482_29 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文
第三十条　有下列情形之一的，取水申请不予批准：
（一）在地下水禁采区取用地下水的；
（二）在取水许可总量已经达到取水许可控制总量的地区增加取水量的；
（三）不符合行业用水定额和节水规定的；
（四）取水、退水布局不合理的；
（五）可能对水功能区水域使用功能造成重大损害的；
（六）城市公共供水管网能够满足用水需要时，建设项目自备取水设施取用地下水的；
（七）列入高耗水产业准入负面清单和淘汰类高耗水产业目录的建设项目；
（八）可能对第三者或者公共利益产生重大损害的；
（九）法律、行政法规规定的其他情形。
任一情形 · 「有下列情形之一的，取水申请不予批准：」
-/
def check_c2dd07cbd482_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_c2dd07cbd482_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_c2dd07cbd482_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_c2dd07cbd482_30, and_assoc]
example : (check_c2dd07cbd482_30 false false false false false false false false false, check_c2dd07cbd482_30 false false false false false false false false true, check_c2dd07cbd482_30 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文
第三十六条　有下列情形之一的，取水量按照日最大取水能力计算：
（一）未按照规定安装取水计量设施的；
（二）计量设施不合格或者运行不正常的；
（三）拒不提供或者伪造取用水资料的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，取水量按照日最大取水能力计算：」
-/
def check_c2dd07cbd482_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c2dd07cbd482_36 (x1 x2 x3 x4 : Bool) :
    check_c2dd07cbd482_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c2dd07cbd482_36, and_assoc]
example : (check_c2dd07cbd482_36 false false false false, check_c2dd07cbd482_36 false false false true, check_c2dd07cbd482_36 true false false false) =
    (false, true, true) := by decide

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文
第三十七条　有下列情形之一的，水行政主管部门应当对取水单位或者个人的取水量予以限制：
（一）水源条件发生重大变化，不能满足本地区正常供水的；
（二）因地下水严重超采或者地下水开采引起地面沉降等地质灾害的；
（三）取水、退水对水功能区水域使用功能、生态与环境造成严重影响的；
（四）出现需要限制取水量的其他特殊情况的。
任一情形 · 「有下列情形之一的，水行政主管部门应当对取水单位或者个人的取水量予以限制：」
-/
def check_c2dd07cbd482_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c2dd07cbd482_37 (x1 x2 x3 x4 : Bool) :
    check_c2dd07cbd482_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c2dd07cbd482_37, and_assoc]
example : (check_c2dd07cbd482_37 false false false false, check_c2dd07cbd482_37 false false false true, check_c2dd07cbd482_37 true false false false) =
    (false, true, true) := by decide

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文
第四十一条　违反本条例第二十四条规定，有下列行为之一的，责令停止违法行为，限期清除障碍或者采取其他补救措施，按照下列规定予以处罚：
（一）建设妨碍行洪的建筑物、构筑物的，处一万元以上五万元以下罚款；
（二）在堤防和护堤地取土、打井、放牧、挖窖、建窑、葬坟、晒粮、垦植的，处二千元以上二万元以下罚款；
（三）在堤防和护堤地建房、开渠、存放物料、开采地下资源、进行考古发掘以及设立集市贸易的，处一万元以上五万元以下罚款。
任一情形 · 「违反本条例第二十四条规定，有下列行为之一的，责令停止违法行为，限期清除障碍或者采取其他补救措施，按照下列规定予以处罚：」
-/
def check_6699a2a37f4b_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6699a2a37f4b_41 (x1 x2 x3 : Bool) :
    check_6699a2a37f4b_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6699a2a37f4b_41, and_assoc]
example : (check_6699a2a37f4b_41 false false false, check_6699a2a37f4b_41 false false true, check_6699a2a37f4b_41 true false false) =
    (false, true, true) := by decide

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文
第四十二条　违反本条例第二十四条规定，有下列行为之一的，责令停止违法行为，采取治理措施消除污染，处十万元以上一百万元以下的罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）排放、倾倒、堆放、贮存工业废渣等工业固体废物和其他污染物的；
（二）排放、倾倒、堆放、贮存垃圾和其他废弃物的。
违反前款第一项规定的，由生态环境主管部门依法予以处罚；违反前款第二项规定的，由综合行政执法部门依法予以处罚。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_6699a2a37f4b_42 := inBand 10000000 100000000
theorem rule_6699a2a37f4b_42 (fen : Nat) :
    check_6699a2a37f4b_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_6699a2a37f4b_42 9999999, check_6699a2a37f4b_42 10000000, check_6699a2a37f4b_42 100000000, check_6699a2a37f4b_42 100000001) =
    (false, true, true, false) := by decide

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文
第四十三条　违反本条例第二十五条规定，未经许可有下列行为之一的，责令停止违法行为，限期恢复原状或者采取其他补救措施，按照下列规定予以处罚：
（一）采砂、取土、淘金的，有违法所得的，没收违法所得，并处违法所得三倍以上五倍以下罚款；没有违法所得的，处一千元以上一万元以下罚款；
（二）弃置砂石或者淤泥，影响行洪的，处一万元以上五万元以下罚款；
（三）爆破、钻探的，处一万元以上五万元以下罚款；
（四）挖筑鱼塘、在河道滩地存放物料的，处一万元以上三万元以下罚款；
（五）在河道滩地修建厂房或者其他建（构）筑设施，影响行洪的，处一万元以上五万元以下罚款；
（六）在河道滩地开采地下资源、进行考古发掘的，没收违法所得，处一万元以上三万元以下罚款。
任一情形 · 「违反本条例第二十五条规定，未经许可有下列行为之一的，责令停止违法行为，限期恢复原状或者采取其他补救措施，按照下列规定予以处罚：」
-/
def check_6699a2a37f4b_43 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6699a2a37f4b_43 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6699a2a37f4b_43 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6699a2a37f4b_43, and_assoc]
example : (check_6699a2a37f4b_43 false false false false false false, check_6699a2a37f4b_43 false false false false false true, check_6699a2a37f4b_43 true false false false false false) =
    (false, true, true) := by decide

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文
第四十五条　违反本条例第三十一条规定，非管理人员操作、破坏河道上的涵闸闸门，干扰河道管理单位正常工作的，责令停止违法行为，赔偿损失，采取补救措施，可以处五百元以上二千元以下罚款；应当给予治安管理处罚的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_6699a2a37f4b_45 := inBand 50000 200000
theorem rule_6699a2a37f4b_45 (fen : Nat) :
    check_6699a2a37f4b_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_6699a2a37f4b_45 49999, check_6699a2a37f4b_45 50000, check_6699a2a37f4b_45 200000, check_6699a2a37f4b_45 200001) =
    (false, true, true, false) := by decide

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文
第八条　零售烟草制品，应当按照烟草专卖法及其实施条例的规定申请领取烟草专卖零售许可证；未取得烟草专卖零售许可证的，不得从事烟草制品零售业务。
申请领取烟草专卖零售许可证，应当向县（市、区）烟草专卖行政主管部门提出申请。烟草专卖行政主管部门应当自受理申请之日起二十日内作出准予许可或者不准予许可的书面决定。
市烟草专卖行政主管部门应当根据人口、交通等实际情况合理布局烟草制品零售点。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_9a2180065b06_8 := remaining .day 20
theorem rule_9a2180065b06_8 (used : Nat) :
    (∃ r : Int, check_9a2180065b06_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_9a2180065b06_8 .day 19, check_9a2180065b06_8 .day 20, check_9a2180065b06_8 .day 21, check_9a2180065b06_8 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文
第二十四条　违反本条例规定，有下列行为之一的，由烟草专卖行政主管部门按照下列规定给予处罚：
（一）擅自生产、销售、使用供货标识或者销售无供货标识烟草制品的，责令停止生产、销售、使用，没收违法所得、供货标识及无供货标识的烟草制品，可以并处违法所得一倍以上三倍以下罚款；违法所得无法计算的，可以并处二千元以上一万元以下罚款；
（二）擅自购买烟草专用机械、卷烟纸、滤嘴棒、烟用丝束的，没收其烟草专用机械、卷烟纸、滤嘴棒、烟用丝束；
（三）储存卷烟、雪茄烟五十条以上或者烟叶一百公斤以上及储存其它烟草专卖品无合法有效证明的，没收其烟草专卖品，可以并处烟草专卖品价值百分之五十以上一倍以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由烟草专卖行政主管部门按照下列规定给予处罚：」
-/
def check_9a2180065b06_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9a2180065b06_24 (x1 x2 x3 : Bool) :
    check_9a2180065b06_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9a2180065b06_24, and_assoc]
example : (check_9a2180065b06_24 false false false, check_9a2180065b06_24 false false true, check_9a2180065b06_24 true false false) =
    (false, true, true) := by decide

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文
第二十五条　违反本条例规定，有下列行为之一的，由烟草专卖、工商部门按照下列规定给予处罚：
（一）无烟草专卖零售许可证经营烟草制品零售业务的，责令停止经营烟草制品零售业务，没收违法所得，处以违法经营总额百分之二十以上百分之五十以下罚款；
（二）销售未加贴专门标识非法进口卷烟的，没收违法所得和非法进口卷烟，可以并处违法所得一倍以上三倍以下罚款；违法所得无法计算的，可以并处二千元以上一万元以下罚款；
（三）知道或者应当知道他人从事非法进口卷烟活动，而为其提供藏匿、运输、邮寄等便利条件的，没收违法所得和藏匿、运输、邮寄的非法进口卷烟，并处以二千元以上一万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由烟草专卖、工商部门按照下列规定给予处罚：」
-/
def check_9a2180065b06_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9a2180065b06_25 (x1 x2 x3 : Bool) :
    check_9a2180065b06_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9a2180065b06_25, and_assoc]
example : (check_9a2180065b06_25 false false false, check_9a2180065b06_25 false false true, check_9a2180065b06_25 true false false) =
    (false, true, true) := by decide

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文
第二十六条　违反本条例规定，有下列行为之一的，由烟草专卖、工商、质监部门按照下列规定给予处罚：
（一）生产、销售假冒伪劣烟草专卖品的，责令其停止违法行为，没收其生产、销售的烟草专卖品、违法所得和用于生产、销售的专用工具、设备及原辅材料，并处烟草专卖品价值一倍以上二倍以下罚款；
（二）知道或者应当知道他人从事生产、销售假冒伪劣烟草专卖品而为其提供场地、储存、运输或者其他服务的，没收违法所得及其储存、运输的烟草专卖品，可以并处违法所得一倍以上三倍以下罚款；违法所得无法计算的，可以并处二千元以上一万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由烟草专卖、工商、质监部门按照下列规定给予处罚：」
-/
def check_9a2180065b06_26 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_9a2180065b06_26 (x1 x2 : Bool) :
    check_9a2180065b06_26 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_9a2180065b06_26]
example : (check_9a2180065b06_26 false false, check_9a2180065b06_26 false true, check_9a2180065b06_26 true false) =
    (false, true, true) := by decide

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文
第二十条　瓶装燃气经营企业不得有下列行为：
（一）在销售的液化石油气中掺混其他物质；
（二）在核定的经营场所外储存、销售瓶装燃气；
（三）违规处置液化石油气残液；
（四）擅自拆修或者改换瓶阀、检验标识和瓶体漆色；
（五）提供未标明其权属单位标记的气瓶；
（六）法规规定的其他禁止性行为。
禁止行为 · 「瓶装燃气经营企业不得有下列行为：」
-/
def check_828f9557fba9_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_828f9557fba9_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_828f9557fba9_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_828f9557fba9_20, and_assoc]
example : (check_828f9557fba9_20 false false false false false false, check_828f9557fba9_20 false false false false false true, check_828f9557fba9_20 true false false false false false) =
    (false, true, true) := by decide

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文
第二十一条　汽车加气站经营企业不得有下列行为：
（一）储气瓶（罐）拖车或者槽车在划定的区域外停放或者总容量超过核定容量；
（二）向无压力容器使用证或者与使用证登记信息不一致的汽车储气瓶（罐）加气；
（三）向超过检验期限或者使用年限的储气瓶（罐）加气；
（四）违反安全操作规程进行加气或者卸气作业。
禁止行为 · 「汽车加气站经营企业不得有下列行为：」
-/
def check_828f9557fba9_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_828f9557fba9_21 (x1 x2 x3 x4 : Bool) :
    check_828f9557fba9_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_828f9557fba9_21, and_assoc]
example : (check_828f9557fba9_21 false false false false, check_828f9557fba9_21 false false false true, check_828f9557fba9_21 true false false false) =
    (false, true, true) := by decide

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文
第二十八条　用户变更户名、燃气使用性质的，应当到燃气经营企业办理相关手续。燃气经营企业应当在接到申请之日起三个工作日内办理。
工作日数余量 · 「三个工作日内」
-/
def check_828f9557fba9_28 := remaining .workday 3
theorem rule_828f9557fba9_28 (used : Nat) :
    (∃ r : Int, check_828f9557fba9_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_828f9557fba9_28 .workday 2, check_828f9557fba9_28 .workday 3, check_828f9557fba9_28 .workday 4, check_828f9557fba9_28 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文
第四十二条　违反本条例第十五条规定，未取得燃气经营许可证从事燃气经营活动的，由城管执法部门处五万元以上五十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_828f9557fba9_42 := inBand 5000000 50000000
theorem rule_828f9557fba9_42 (fen : Nat) :
    check_828f9557fba9_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_828f9557fba9_42 4999999, check_828f9557fba9_42 5000000, check_828f9557fba9_42 50000000, check_828f9557fba9_42 50000001) =
    (false, true, true, false) := by decide

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文
第四十三条　违反本条例规定，燃气经营企业有第十六条、第十八条、第十九条、第二十条、第二十一条规定行为之一的，由城管执法部门处一万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，由发证机关吊销燃气经营许可证。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_828f9557fba9_43 := inBand 1000000 10000000
theorem rule_828f9557fba9_43 (fen : Nat) :
    check_828f9557fba9_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_828f9557fba9_43 999999, check_828f9557fba9_43 1000000, check_828f9557fba9_43 10000000, check_828f9557fba9_43 10000001) =
    (false, true, true, false) := by decide

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文
第四十五条　违反本条例规定第三十二条、第三十三条、第三十七条规定的，由城管执法部门处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_828f9557fba9_45 := inBand 1000000 10000000
theorem rule_828f9557fba9_45 (fen : Nat) :
    check_828f9557fba9_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_828f9557fba9_45 999999, check_828f9557fba9_45 1000000, check_828f9557fba9_45 10000000, check_828f9557fba9_45 10000001) =
    (false, true, true, false) := by decide

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文
第四十六条　违反本条例第三十四条规定的，由城管执法部门对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_828f9557fba9_46 := inBand 5000000 10000000
theorem rule_828f9557fba9_46 (fen : Nat) :
    check_828f9557fba9_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_828f9557fba9_46 4999999, check_828f9557fba9_46 5000000, check_828f9557fba9_46 10000000, check_828f9557fba9_46 10000001) =
    (false, true, true, false) := by decide

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文
第四十七条　违反本条例第三十五条规定，建设单位未与燃气经营企业制定燃气设施保护方案或者未落实相应的保护措施的，由城管执法部门处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_828f9557fba9_47 := inBand 1000000 10000000
theorem rule_828f9557fba9_47 (fen : Nat) :
    check_828f9557fba9_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_828f9557fba9_47 999999, check_828f9557fba9_47 1000000, check_828f9557fba9_47 10000000, check_828f9557fba9_47 10000001) =
    (false, true, true, false) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第二十三条　计票时，业主委员会应当邀请不少于五名业主担任监票人、计票人，可以邀请第三方参与监票。业主委员会成员、业主委员会成员候选人及其近亲属不得担任监票人、计票人。监票人、计票人应当签名确认统计的表决结果。
业主委员会应当将选票、表决票于收取当日交由所在地居民委员会临时保管，并自投票期限届满之日起七日内在保管场所完成选票、表决票的统计。表决结果应当于产生当日在物业管理区域内公示，公示期不少于五日，并在公示期内报街道办事处、镇人民政府。公示期满无异议或者异议处理完毕后，居民委员会应当将选票、表决票交还业主委员会保管，保管期限为五年。
表决结果公示内容应当包括已投票业主的房屋坐落位置、专有部分面积、表决意见，已投票业主的总人数和专有部分总面积，未投票业主的总人数和专有部分总面积、全体业主表决意见的汇总结果等。
逾期未公示业主大会会议表决结果，或者公示内容不符合本条规定的，由街道办事处、镇人民政府责令限期改正；逾期未改正的，由街道办事处、镇人民政府予以公告。
业主大会会议表决结果公示期限届满，对表决结果无异议或者异议不成立的，表决结果自公示期限届满次日起生效，业主委员会应当及时通告全体业主。
日数余量 · 「自投票期限届满之日起七日内」
-/
def check_6a0924ef5b6d_23 := remaining .day 7
theorem rule_6a0924ef5b6d_23 (used : Nat) :
    (∃ r : Int, check_6a0924ef5b6d_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_6a0924ef5b6d_23 .day 6, check_6a0924ef5b6d_23 .day 7, check_6a0924ef5b6d_23 .day 8, check_6a0924ef5b6d_23 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第二十四条　有下列情形之一的，业主委员会应当召集业主大会临时会议：
（一）有百分之二十以上业主提议的；
（二）物业管理区域内突发紧急情况且亟需业主共同决定的；
（三）业主大会议事规则或者管理规约约定的其他情形。
任一情形 · 「有下列情形之一的，业主委员会应当召集业主大会临时会议：」
-/
def check_6a0924ef5b6d_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6a0924ef5b6d_24 (x1 x2 x3 : Bool) :
    check_6a0924ef5b6d_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6a0924ef5b6d_24, and_assoc]
example : (check_6a0924ef5b6d_24 false false false, check_6a0924ef5b6d_24 false false true, check_6a0924ef5b6d_24 true false false) =
    (false, true, true) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第二十五条　建设单位或者前期物业服务人应当自交付之日起十日内向街道办事处、镇人民政府、区县住房和城乡建设主管部门报告交付业主户数、面积及所占比例等情况；分期交付的，自每期交付之日起十日内报告相关情况。
符合下列条件之一的，可以召开首次业主大会会议:
（一）已交付业主的专有部分面积占比达到百分之五十以上；
（二）已交付业主的人数占比达到百分之五十以上;
（三）自首套物业交付业主之日起满两年且已交付业主的人数占比达到百分之二十五以上。
达到召开首次业主大会会议条件的，街道办事处、镇人民政府应当在六十日内组建业主大会筹备组。建设单位、前期物业服务人应当按照街道办事处、镇人民政府的要求提交书面报告。书面报告应当包含物业建筑总面积、物业出售面积、交付时间和业主姓名、房屋坐落、专有部分建筑面积等内容。建设单位、前期物业服务人对提交资料的真实性、完整性负责，不得拒绝提供，不得隐匿、篡改、伪造、漏报、瞒报。
达到召开首次业主大会会议条件，街道办事处、镇人民政府未依法组建筹备组的，物业管理区域内五人以上业主有权联名提出成立业主大会的申请，街道办事处、镇人民政府应当自收到申请之日起十日内予以核实。对符合条件的，街道办事处、镇人民政府应当要求建设单位或者前期物业服务人限期提交本条第三款规定的书面报告，并在六十日内成立筹备组。
建设单位、前期物业服务人未按照规定报告情况的，街道办事处、镇人民政府有权向不动产登记机构查询业主姓名、房屋坐落、专有部分建筑面积，不动产登记机构应当及时提供。
日数余量 · 「自交付之日起十日内」
-/
def check_6a0924ef5b6d_25 := remaining .day 10
theorem rule_6a0924ef5b6d_25 (used : Nat) :
    (∃ r : Int, check_6a0924ef5b6d_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6a0924ef5b6d_25 .day 9, check_6a0924ef5b6d_25 .day 10, check_6a0924ef5b6d_25 .day 11, check_6a0924ef5b6d_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第二十六条　筹备组由七人以上单数组成。组长应当由街道办事处、镇人民政府派员担任，负责主持和召集筹备组工作，其他成员由业主、居民委员会、建设单位、前期物业服务人代表组成，其中业主代表所占比例不得低于筹备组总人数的二分之一。建设单位、前期物业服务人未参加的，不影响筹备组成立。
筹备组中的业主代表应当通过业主推荐或者自荐的方式产生。被推荐或者自荐人数较多的，应当由业主协商确定；协商不能确定的，根据获得推荐的人数多少确定，人数多者优先，人数相同的，以面积多者优先。
筹备组应当自成立之日起十日内，将其成员名单和工作职责进行公告。
日数余量 · 「自成立之日起十日内」
-/
def check_6a0924ef5b6d_26 := remaining .day 10
theorem rule_6a0924ef5b6d_26 (used : Nat) :
    (∃ r : Int, check_6a0924ef5b6d_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6a0924ef5b6d_26 .day 9, check_6a0924ef5b6d_26 .day 10, check_6a0924ef5b6d_26 .day 11, check_6a0924ef5b6d_26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第二十八条　筹备组应当自成立之日起九十日内组织召开首次业主大会会议。有特殊情况的，经街道办事处、镇人民政府同意，可以延长三十日，并在物业管理区域公告。
首次业主大会会议应当通过管理规约、业主大会议事规则，选举产生业主委员会。业主委员会选举产生之日起，筹备组自行解散。
未完成组织召开首次业主大会会议任务的，筹备组自行解散。自筹备组解散之日起九十日内，街道办事处、镇人民政府应当重新组建筹备组，按照本条例规定的程序和期限再次组织召开首次业主大会会议。
日数余量 · 「自成立之日起九十日内」
-/
def check_6a0924ef5b6d_28 := remaining .day 90
theorem rule_6a0924ef5b6d_28 (used : Nat) :
    (∃ r : Int, check_6a0924ef5b6d_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_6a0924ef5b6d_28 .day 89, check_6a0924ef5b6d_28 .day 90, check_6a0924ef5b6d_28 .day 91, check_6a0924ef5b6d_28 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第三十三条　业主委员会应当自选举产生之日起三十日内，向物业所在地的区县住房和城乡建设主管部门备案。备案时应当提交下列材料：
（一）关于选举情况的报告；
（二）业主大会议事规则、管理规约；
（三）业主大会表决结果明细表、汇总表；
（四）业主大会会议决定；
（五）业主委员会成员和候补成员的姓名、职务、房屋坐落、联系方式等基本情况。
区县住房和城乡建设主管部门自收到备案材料之日起十日内，对符合条件的出具备案证明和印章刻制证明，将相关备案信息录入物业管理服务信息系统，并将相关信息推送街道办事处、镇人民政府。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_6a0924ef5b6d_33 := remaining .day 30
theorem rule_6a0924ef5b6d_33 (used : Nat) :
    (∃ r : Int, check_6a0924ef5b6d_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6a0924ef5b6d_33 .day 29, check_6a0924ef5b6d_33 .day 30, check_6a0924ef5b6d_33 .day 31, check_6a0924ef5b6d_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第三十六条　业主委员会应当按照业主大会的决定及议事规则召开会议。业主委员会会议由主任或者主任委托的副主任负责召集，可以邀请社区居民委员会派人参加会议。业主委员会会议应当由三分之二以上成员出席，作出决定时应当经全体成员过半数同意。业主委员会应当自业主大会、业主委员会作出决定之日起三日内，将业主大会、业主委员会的决定以书面形式在物业管理区域内公告。
业主委员会会议的书面记录应当妥善保存，保存时间至少为五年，涉及业主重要权益的，应当长期保存。
业主大会、业主委员会依法作出的决定，对本物业管理区域内的全体业主具有约束力。
业主大会、业主委员会的决定不得违反法律、法规和管理规约、业主大会议事规则的规定。违反法律、法规等规定的，街道办事处、镇人民政府应当责令限期改正或者撤销其决定，并向全体业主公告。业主大会、业主委员会作出的决定侵害业主合法权益的,受侵害的业主可以请求人民法院予以撤销。
日数余量 · 「自业主大会、业主委员会作出决定之日起三日内」
-/
def check_6a0924ef5b6d_36 := remaining .day 3
theorem rule_6a0924ef5b6d_36 (used : Nat) :
    (∃ r : Int, check_6a0924ef5b6d_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_6a0924ef5b6d_36 .day 2, check_6a0924ef5b6d_36 .day 3, check_6a0924ef5b6d_36 .day 4, check_6a0924ef5b6d_36 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第三十九条　业主委员会成员、候补成员有下列情形之一的，由业主大会或者业主委员会根据业主大会的授权，决定是否终止其成员资格：
（一）拒不执行业主大会决定的；
（二）挪用、侵占业主住宅专项维修资金、公共收入的；
（三）虚构、转移、隐匿、篡改、毁弃或者拒绝、拖延提供物业管理有关文件、资料的；
（四）擅自使用业主大会、业主委员会印章的；
（五）违反业主大会议事规则或者未经业主大会决定与物业服务人签订、变更物业服务合同的；
（六）索取、收受建设单位、物业服务人等与其履行职务有利害关系的单位或者个人提供的利益或者报酬的；
（七）非法收集、使用、传输、买卖在物业管理活动中获取的业主个人信息的；
（八）违法搭建建（构）筑物等违反管理规约和侵害业主合法权益行为的；
（九）本人、配偶及其直系亲属在为本物业管理区域提供物业服务的企业任职的；
（十）有法律、法规以及管理规约、业主大会议事规则规定的其他情形的。
任一情形 · 「业主委员会成员、候补成员有下列情形之一的，由业主大会或者业主委员会根据业主大会的授权，决定是否终止其成员资格：」
-/
def check_6a0924ef5b6d_39 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_6a0924ef5b6d_39 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_6a0924ef5b6d_39 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_6a0924ef5b6d_39, and_assoc]
example : (check_6a0924ef5b6d_39 false false false false false false false false false false, check_6a0924ef5b6d_39 false false false false false false false false false true, check_6a0924ef5b6d_39 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第四十一条　新一届业主委员会选举产生后，应当按照规定向区县住房和城乡建设主管部门备案，并按照要求进行公示。
原业主委员会应当自任期届满之日起三日内，在街道办事处、镇人民政府的监督下，将其保管和使用的印章、资金、办公用房、物品和资料等移交新一届业主委员会。拒不移交的，物业所在地公安机关应当予以协助。
日数余量 · 「自任期届满之日起三日内」
-/
def check_6a0924ef5b6d_41 := remaining .day 3
theorem rule_6a0924ef5b6d_41 (used : Nat) :
    (∃ r : Int, check_6a0924ef5b6d_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_6a0924ef5b6d_41 .day 2, check_6a0924ef5b6d_41 .day 3, check_6a0924ef5b6d_41 .day 4, check_6a0924ef5b6d_41 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第五十一条　建设单位应当建立健全质量保修期内新建物业售后维修服务体系，在物业管理区域内设立专门的房屋售后服务中心，公示维保单位的名称、维保联系人和维保电话，用于处理建设遗留问题和接受业主报修，按照国家和省、市有关规定承担物业的保修责任。建设单位应当自接到保修诉求之日起三日内给予答复，并在三十日内维修完毕。
在质量保修期内建设单位未及时履行保修义务的，业主有权向市、区县住房和城乡建设主管部门投诉，也可以向人民法院提起诉讼。
日数余量 · 「自接到保修诉求之日起三日内」
-/
def check_6a0924ef5b6d_51 := remaining .day 3
theorem rule_6a0924ef5b6d_51 (used : Nat) :
    (∃ r : Int, check_6a0924ef5b6d_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_6a0924ef5b6d_51 .day 2, check_6a0924ef5b6d_51 .day 3, check_6a0924ef5b6d_51 .day 4, check_6a0924ef5b6d_51 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第五十二条　建设单位与前期物业服务人订立的前期物业服务合同存续期间，业主大会或者业主依法共同决定选聘新物业服务人或者续聘前期物业服务人的，自新签订的物业服务合同生效之日起，前期物业服务合同终止；经业主大会或者业主依法共同决定解聘前期物业服务人实行自行管理的，自解聘决定送达之日起，前期物业服务合同终止。
新签订的物业服务合同中应当包括经业主大会或者业主共同决定的物业服务费、停车服务费的收费标准和空置房物业服务费的收费比例、公共收入扣除比例等内容。
物业服务人应当自签订物业服务合同之日起十日内，将物业服务合同报所在地区县住房和城乡建设主管部门备案。
日数余量 · 「自签订物业服务合同之日起十日内」
-/
def check_6a0924ef5b6d_52 := remaining .day 10
theorem rule_6a0924ef5b6d_52 (used : Nat) :
    (∃ r : Int, check_6a0924ef5b6d_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6a0924ef5b6d_52 .day 9, check_6a0924ef5b6d_52 .day 10, check_6a0924ef5b6d_52 .day 11, check_6a0924ef5b6d_52 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第五十七条　物业服务人不得有下列行为：
（一）违反物业服务合同减少物业服务事项、降低物业服务标准；
（二）采取中断供水、供电、供气、供热或者限制业主及其车辆出入等方式催收物业费；
（三）擅自增加收费项目、提高收费标准；
（四）非法收集、使用、传输、买卖在物业服务活动中获取的业主个人信息；
（五）擅自处分属于业主的物业共有部分、共用设施设备的所有权或者使用权；
（六）挪用、侵占住宅专项维修资金、业主公共收入；
（七）擅自拆除、损坏物业管理区域内的共用设施设备；
（八）擅自撤出或者拒不撤出物业管理区域；
（九）终止服务撤出时，拒不移交属于业主共有的档案资料、物品、资金等；
（十）损害业主合法利益的其他行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_6a0924ef5b6d_57 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_6a0924ef5b6d_57 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_6a0924ef5b6d_57 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_6a0924ef5b6d_57, and_assoc]
example : (check_6a0924ef5b6d_57 false false false false false false false false false false, check_6a0924ef5b6d_57 false false false false false false false false false true, check_6a0924ef5b6d_57 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第六十四条　物业服务项目交接时，原物业服务人应当与业主委员会、新物业服务人签订交接协议，并履行下列义务：
（一）移交物业服务用房、相关设施及本条例第五十条规定的档案和资料；
（二）结算物业服务费和预收、代收的物业管理区域公共收入等费用；
（三）结清委托专业性服务企业对特种设备维修养护、工程施工等开展专项服务的费用；
（四）法律、法规规定的其他事项。
物业服务项目交接完成后，业主委员会应当将交接情况自交接完成之日起三日内在物业管理区域内向全体业主公告。
日数余量 · 「自交接完成之日起三日内」
-/
def check_6a0924ef5b6d_64 := remaining .day 3
theorem rule_6a0924ef5b6d_64 (used : Nat) :
    (∃ r : Int, check_6a0924ef5b6d_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_6a0924ef5b6d_64 .day 2, check_6a0924ef5b6d_64 .day 3, check_6a0924ef5b6d_64 .day 4, check_6a0924ef5b6d_64 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第八十七条　违反本条例第五十五条规定，物业服务人未如实公示、更新相关信息的，责令限期改正；逾期未改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_6a0924ef5b6d_87 := inBand 500000 3000000
theorem rule_6a0924ef5b6d_87 (fen : Nat) :
    check_6a0924ef5b6d_87 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_6a0924ef5b6d_87 499999, check_6a0924ef5b6d_87 500000, check_6a0924ef5b6d_87 3000000, check_6a0924ef5b6d_87 3000001) =
    (false, true, true, false) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第八十八条　违反本条例第五十七条规定，物业服务人采取中断供水、供电、供气、供热或者限制业主及其车辆出入等方式催收物业费的，责令限期改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_6a0924ef5b6d_88 := inBand 1000000 5000000
theorem rule_6a0924ef5b6d_88 (fen : Nat) :
    check_6a0924ef5b6d_88 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6a0924ef5b6d_88 999999, check_6a0924ef5b6d_88 1000000, check_6a0924ef5b6d_88 5000000, check_6a0924ef5b6d_88 5000001) =
    (false, true, true, false) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第八十九条　违反本条例第六十五条规定，物业服务人拒不撤出物业服务区域的，责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_6a0924ef5b6d_89 := inBand 1000000 10000000
theorem rule_6a0924ef5b6d_89 (fen : Nat) :
    check_6a0924ef5b6d_89 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6a0924ef5b6d_89 999999, check_6a0924ef5b6d_89 1000000, check_6a0924ef5b6d_89 10000000, check_6a0924ef5b6d_89 10000001) =
    (false, true, true, false) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第九十条　违反本条例第七十五条规定，建设单位在商品房销售时，未将规划配建的车位（库）的数量、位置、面积予以明确并公示的，责令限期改正，给予警告；逾期未改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_6a0924ef5b6d_90 := inBand 5000000 10000000
theorem rule_6a0924ef5b6d_90 (fen : Nat) :
    check_6a0924ef5b6d_90 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6a0924ef5b6d_90 4999999, check_6a0924ef5b6d_90 5000000, check_6a0924ef5b6d_90 10000000, check_6a0924ef5b6d_90 10000001) =
    (false, true, true, false) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第九十五条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_6a0924ef5b6d_95 := reached 20220501
theorem rule_6a0924ef5b6d_95 (d : Nat) (h : check_6a0924ef5b6d_95 d) (later : Nat) (le : d ≤ later) :
    check_6a0924ef5b6d_95 later := reached_later h le
example : ¬ check_6a0924ef5b6d_95 20220430 ∧ check_6a0924ef5b6d_95 20220501 := by
  unfold check_6a0924ef5b6d_95 reached
  decide

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文
第五十条　单位和个人未在指定的地点分类投放生活垃圾的，由综合行政执法部门责令改正；拒不改正的，对单位处五万元以上五十万元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_5792722dfe78_50 := inBand 5000000 50000000
theorem rule_5792722dfe78_50 (fen : Nat) :
    check_5792722dfe78_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_5792722dfe78_50 4999999, check_5792722dfe78_50 5000000, check_5792722dfe78_50 50000000, check_5792722dfe78_50 50000001) =
    (false, true, true, false) := by decide

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文
第三十四条　电力企业应当保障电能质量符合国家标准，在发、供电系统正常运行的情况下，应当按照供用电合同的规定连续向用户供电，不得无故中断。但有下列情形之一的，电力供应企业按照国家有关规定可以中止供电：
（一）遭遇不可抗力或者紧急避险的；
（二）有证据表明用户有窃电行为的；
（三）用户运行中的受电设施不符合有关安全规范和标准，经整改仍不合格的；
（四）用户的用电设备对电能质量产生干扰与妨碍，经整改仍不合格的；
（五）用户在限期内不拆除私增用电容量设施或者设备的；
（六）用户擅自转供电的；
（七）用户违反安全用电规定用电，危害供用电安全，扰乱供用电秩序拒绝接受检查或者拒不改正的；
（八）电力设施计划检修、临时故障检修的；
（九）用户在电力设施保护区内实施违法作业的；
（十）其他严重影响供电质量、电网安全或者破坏正常供用电秩序的情形。
任一情形 · 「但有下列情形之一的，电力供应企业按照国家有关规定可以中止供电：」
-/
def check_65a54c721f6f_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_65a54c721f6f_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_65a54c721f6f_34 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_65a54c721f6f_34, and_assoc]
example : (check_65a54c721f6f_34 false false false false false false false false false false, check_65a54c721f6f_34 false false false false false false false false false true, check_65a54c721f6f_34 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文
第三十六条　用户对电力供应企业中止供电有异议的，可以向电力供应企业查询，也可以向所在地县（市、区）人民政府电力行政主管部门投诉。电力行政主管部门应当依法受理，并在三个工作日内予以答复。
工作日数余量 · 「三个工作日内」
-/
def check_65a54c721f6f_36 := remaining .workday 3
theorem rule_65a54c721f6f_36 (used : Nat) :
    (∃ r : Int, check_65a54c721f6f_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_65a54c721f6f_36 .workday 2, check_65a54c721f6f_36 .workday 3, check_65a54c721f6f_36 .workday 4, check_65a54c721f6f_36 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文
第七十条　违反本条例第三十九条第一款规定，电力设施产权人未设立电力设施安全警示标志的，由电力行政主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_65a54c721f6f_70 := inBand 1000000 5000000
theorem rule_65a54c721f6f_70 (fen : Nat) :
    check_65a54c721f6f_70 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_65a54c721f6f_70 999999, check_65a54c721f6f_70 1000000, check_65a54c721f6f_70 5000000, check_65a54c721f6f_70 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
