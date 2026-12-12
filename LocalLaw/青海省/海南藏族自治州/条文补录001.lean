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

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文
第二十九条　经营单位违反本条例规定，使用或者提供使用禁止、限制目录内不可降解一次性塑料制品，或者未按照国家有关规定报告塑料袋等一次性塑料制品使用情况的，由自治州、县人民政府工业商务和信息化、邮政管理等部门责令限期改正，没收违法销售的不可降解一次性塑料制品；逾期不改正的，处一万元以上十万元以下罚款。
零售摊贩违反本条例规定，使用或者提供使用禁止、限制目录内不可降解一次性塑料制品的，由自治州、县人民政府市场监督管理、城市管理部门按照职责分工，责令限期改正，没收违法销售的不可降解一次性塑料制品；逾期不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_91f41f89ee51_29 := inBand 1000000 10000000
theorem rule_91f41f89ee51_29 (fen : Nat) :
    check_91f41f89ee51_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_91f41f89ee51_29 999999, check_91f41f89ee51_29 1000000, check_91f41f89ee51_29 10000000, check_91f41f89ee51_29 10000001) =
    (false, true, true, false) := by decide

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文
第三十二条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_91f41f89ee51_32 := reached 20240101
theorem rule_91f41f89ee51_32 (d : Nat) (h : check_91f41f89ee51_32 d) (later : Nat) (le : d ≤ later) :
    check_91f41f89ee51_32 later := reached_later h le
example : ¬ check_91f41f89ee51_32 20231231 ∧ check_91f41f89ee51_32 20240101 := by
  unfold check_91f41f89ee51_32 reached
  decide

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文
第三十四条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_aa407425dced_34 := reached 20260901
theorem rule_aa407425dced_34 (d : Nat) (h : check_aa407425dced_34 d) (later : Nat) (le : d ≤ later) :
    check_aa407425dced_34 later := reached_later h le
example : ¬ check_aa407425dced_34 20260831 ∧ check_aa407425dced_34 20260901 := by
  unfold check_aa407425dced_34 reached
  decide

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文
第十六条　供热单位应当按照国家安全生产法律法规和行业安全生产标准规范组织安全生产，保障供热安全、稳定、质量合格，并不得有下列行为：
（一）不按照规定时间供热；
（二）擅自中断或者停止供热；
（三）不按规定检修设备；
（四）擅自退出或者部分退出供热经营；
（五）擅自转让、出租供热项目或者供热区域；
（六）发生突发事故不及时抢修；
（七）法律、法规规定的其他影响供热质量、安全的行为。
禁止行为 · 「供热单位应当按照国家安全生产法律法规和行业安全生产标准规范组织安全生产，保障供热安全、稳定、质量合格，并不得有下列行为：」
-/
def check_9c863a61df97_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_9c863a61df97_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_9c863a61df97_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_9c863a61df97_16, and_assoc]
example : (check_9c863a61df97_16 false false false false false false false, check_9c863a61df97_16 false false false false false false true, check_9c863a61df97_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文
第二十六条　热用户需要停止供热的，应当在当年供热期开始三十日前向供热单位提出申请，供热单位应当在接到申请后五个工作日内给予答复。
停热用户应当向供热单位交纳热能损耗补偿费。
工作日数余量 · 「五个工作日内」
-/
def check_9c863a61df97_26 := remaining .workday 5
theorem rule_9c863a61df97_26 (used : Nat) :
    (∃ r : Int, check_9c863a61df97_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_9c863a61df97_26 .workday 4, check_9c863a61df97_26 .workday 5, check_9c863a61df97_26 .workday 6, check_9c863a61df97_26 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文
第三十二条　在供热管网及其附属设施周围一点五米内禁止实施下列行为：
（一）修建建筑物、构筑物；
（二）挖掘、取土、钻探、打桩、埋杆、爆破；
（三）堆放垃圾、杂物，排放污水、腐蚀性液体；
（四）损毁、占用或者擅自移动、拆卸供热管线、井盖、阀门、仪表及标志等设施；
（五）其他危及供热设施安全的行为。
禁止行为 · 「在供热管网及其附属设施周围一点五米内禁止实施下列行为：」
-/
def check_9c863a61df97_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9c863a61df97_32 (x1 x2 x3 x4 x5 : Bool) :
    check_9c863a61df97_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9c863a61df97_32, and_assoc]
example : (check_9c863a61df97_32 false false false false false, check_9c863a61df97_32 false false false false true, check_9c863a61df97_32 true false false false false) =
    (false, true, true) := by decide

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文
第三十三条　热用户不得有下列行为：
（一）擅自拆改供热管道和设施；
（二）在供热设施上安装放水装置，或者擅自安装热水循环装置；
（三）破坏或者擅自安装、改装、拆卸、干扰热计量表具及其他附件；
（四）擅自启闭、调节、移动、拆除入户供热阀门，损坏阀门铅封；
（五）擅自扩大供热面积或者改变用热性质；
（六）其他危害供热设施安全或者影响供热用热的行为。
禁止行为 · 「热用户不得有下列行为：」
-/
def check_9c863a61df97_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9c863a61df97_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9c863a61df97_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9c863a61df97_33, and_assoc]
example : (check_9c863a61df97_33 false false false false false false, check_9c863a61df97_33 false false false false false true, check_9c863a61df97_33 true false false false false false) =
    (false, true, true) := by decide

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文
第三十四条　对违反本条例规定的行为，由县人民政府住房城乡建设主管部门按照下列规定处理：
（一）违反第十六条第一项、第二项、第三项、第六项规定的，责令限期改正；逾期不改正的，处三万元以上十五万元以下罚款；
（二）违反第十六条第四项、第五项规定的，责令停止违法行为，处十万元以上五十万元以下罚款；
（三）违反第十五条第一款、第二十一条规定的，责令限期改正；逾期未改正的，处一千元以上三千元以下罚款；
（四）违反第三十一条第一款规定的，责令限期改正，处一万元以上五万元以下罚款；逾期未改正的，处五万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下的罚款；
（五）违反第三十一条第二款规定的，责令限期改正，恢复原状；逾期未改正的，对个人处五百元以上两千元以下罚款，对单位处三千元以上五千元以下罚款；
（六）违反第三十二条规定的，责令停止违法行为，限期恢复原状或者采取其他补救措施，对个人可以处一千元以上五千元以下罚款，对单位可以处一万元以上五万元以下罚款；
（七）违反第三十三条规定的，责令限期改正，逾期未改正的，对个人处五百元以上三千元以下罚款，对单位处一万元以上五万元以下罚款。
前款违反本条例规定的行为给单位或者个人造成损失的，应当依法承担赔偿责任。
罚款区间 · 「三万元以上十五万元以下罚款」
-/
def check_9c863a61df97_34 := inBand 3000000 15000000
theorem rule_9c863a61df97_34 (fen : Nat) :
    check_9c863a61df97_34 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 12000000 :=
  offset_iff 3000000 15000000 fen (by decide)
example : (check_9c863a61df97_34 2999999, check_9c863a61df97_34 3000000, check_9c863a61df97_34 15000000, check_9c863a61df97_34 15000001) =
    (false, true, true, false) := by decide

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文
第三十八条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_9c863a61df97_38 := reached 20260901
theorem rule_9c863a61df97_38 (d : Nat) (h : check_9c863a61df97_38 d) (later : Nat) (le : d ≤ later) :
    check_9c863a61df97_38 later := reached_later h le
example : ¬ check_9c863a61df97_38 20260831 ∧ check_9c863a61df97_38 20260901 := by
  unfold check_9c863a61df97_38 reached
  decide

/- 《海南藏族自治州快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
原文
第十九条　快递用户对经营快递业务的企业提供寄递服务不满意的，可以向经营快递业务的企业投诉，企业应当自收到投诉之日起七日内予以处理并告知快递用户。
经营快递业务的企业应当健全快递用户投诉申诉处理制度，依法依规、及时妥善处理并答复，确保答复内容与处理结果保持一致，不得虚假答复、拖延处置。
快递用户对快递经营企业投诉处理结果不满意，或者投诉未得到及时处理的，可以向邮政管理部门提出申诉；邮政管理部门应当及时依法处理，并自接到申诉之日起三十日内作出答复。
经营快递业务的企业应当完善快递从业人员投诉澄清免责机制，被快递用户举报、投诉、申诉时，应当对快递从业人员是否存在过错进行调查，听取快递从业人员情况说明，不得以罚款、违法扣费等方式扣减快递从业人员的劳动报酬。
日数余量 · 「自收到投诉之日起七日内」
-/
def check_8bb3989fbee3_19 := remaining .day 7
theorem rule_8bb3989fbee3_19 (used : Nat) :
    (∃ r : Int, check_8bb3989fbee3_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_8bb3989fbee3_19 .day 6, check_8bb3989fbee3_19 .day 7, check_8bb3989fbee3_19 .day 8, check_8bb3989fbee3_19 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文
第十三条　库区管理范围内禁止下列行为：
（一）垦种、圈圩以及其他减少水库库容的活动；
（二）堆放、存贮、倾倒、掩埋固体废弃物或者其他污染物；
（三）新建排污口或者排放污水，在库区水域内清洗装贮过油类或者有毒污染物的车辆、容器；
（四）法律、法规规定的其他危害库区安全、破坏库区生态环境等禁止性行为。
禁止行为 · 「库区管理范围内禁止下列行为：」
-/
def check_cc3f7da3c0f6_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cc3f7da3c0f6_13 (x1 x2 x3 x4 : Bool) :
    check_cc3f7da3c0f6_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cc3f7da3c0f6_13, and_assoc]
example : (check_cc3f7da3c0f6_13 false false false false, check_cc3f7da3c0f6_13 false false false true, check_cc3f7da3c0f6_13 true false false false) =
    (false, true, true) := by decide

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文
第二十八条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_cc3f7da3c0f6_28 := reached 20261101
theorem rule_cc3f7da3c0f6_28 (d : Nat) (h : check_cc3f7da3c0f6_28 d) (later : Nat) (le : d ≤ later) :
    check_cc3f7da3c0f6_28 later := reached_later h le
example : ¬ check_cc3f7da3c0f6_28 20261031 ∧ check_cc3f7da3c0f6_28 20261101 := by
  unfold check_cc3f7da3c0f6_28 reached
  decide

end LocalLaw.Supplement
