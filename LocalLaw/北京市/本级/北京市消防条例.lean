import Std

/- 《北京市消防条例》
国家库镜像公布日 2025-03-26，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市消防条例»

/- 原文 · 第九十二条
第九十二条　单位消防控制室的值班人员有擅离职守等违反国家和本市消防控制室操作规程行为，或者单位未对本单位消防设备操作控制人员、专职和兼职防火人员等重点岗位的人员进行专项培训的，责令改正，可以处五百元以上五千元以下罚款。
-/

/-- 1 号「五百元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount92 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset92 (fen : Nat) :
    (amount92 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) := by
  all_goals simp only [amount92, decide_eq_true_eq] <;> omega

example : (amount92 1 49999, amount92 1 50000, amount92 1 500000, amount92 1 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十三条
第九十三条　住宅区的物业服务企业或者其他管理人违反本条例规定有下列行为之一的，责令改正，处五千元以上五万元以下罚款：
（一）未按照规定对管理区域内的共用消防设施、器材进行维护管理，造成消防设施、器材不能保持完好有效；
（二）划定和设置停车泊位及设施占用、堵塞消防车通道。
住宅区的物业服务企业或者其他管理人对占用、堵塞、封闭疏散通道、安全出口的行为未进行劝阻，或者未按照规定报告的，责令改正，处五百元以上一千元以下罚款。
住宅区的物业服务企业对占用、堵塞、封闭消防车通道的行为未进行劝阻，或者未按照规定报告的，由住房城乡建设部门按照本市物业管理的有关规定作出处罚。
-/

/-- 1 号「五千元以上五万元以下罚款」、2 号「五百元以上一千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount93 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (500 * 100 ≤ fen ∧ fen ≤ 1000 * 100)
  | _ => false

theorem offset93 (fen : Nat) :
    (amount93 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount93 2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount93, decide_eq_true_eq] <;> omega

example : (amount93 1 499999, amount93 1 500000, amount93 1 5000000, amount93 1 5000001) =
    (false, true, true, false) := by decide
example : (amount93 2 49999, amount93 2 50000, amount93 2 100000, amount93 2 100001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十四条
第九十四条　建设工程的施工单位违反本条例规定，有下列行为之一的，责令改正，处警告或者二千元以上二万元以下罚款，对单位直接负责的主管人员和其他直接责任人员可以并处二百元以上二千元以下罚款：
（一）施工暂设和安全网、围网、施工保温材料不符合消防安全规范或者使用易燃、可燃材料；
（二）违反消防安全管理规定存放、保管、使用施工材料；
（三）在建设工程内设置宿舍；
（四）未设置临时消防车通道或者有在临时消防车通道上堆物、堆料等挤占临时消防车通道情形；
（五）未按照规定配置消防器材或者设置临时消防给水系统；
（六）使用不符合产品质量标准的临时用电设备和电线。
-/

/-- 1 号「二千元以上二万元以下罚款」、2 号「二百元以上二千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount94 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | 2 => decide (200 * 100 ≤ fen ∧ fen ≤ 2000 * 100)
  | _ => false

theorem offset94 (fen : Nat) :
    (amount94 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) ∧
    (amount94 2 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount94, decide_eq_true_eq] <;> omega

example : (amount94 1 199999, amount94 1 200000, amount94 1 2000000, amount94 1 2000001) =
    (false, true, true, false) := by decide
example : (amount94 2 19999, amount94 2 20000, amount94 2 200000, amount94 2 200001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十五条
第九十五条　人员密集场所的经营管理人未在使用天然气、液化石油气的场所安装浓度检测报警装置的，由城市管理综合执法部门责令改正，可以处一万元以上三万元以下罚款。
-/

/-- 1 号「一万元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount95 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset95 (fen : Nat) :
    (amount95 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount95, decide_eq_true_eq] <;> omega

example : (amount95 1 999999, amount95 1 1000000, amount95 1 3000000, amount95 1 3000001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十六条
第九十六条　违反本条例规定，有下列行为之一的，责令改正，可以处一万元以上三万元以下罚款：
（一）高层建筑、人防工程和普通地下室的管理使用人维修消防设施未采取有效替代措施；
（二）占用人防工程和普通地下室安全出口外的人员疏散场地；
（三）在人防工程和普通地下室内使用液化石油气；
（四）对共用的消防场地和设施，未明确统一的管理责任人；
（五）高层建筑未按规定进行带水运行测试；
（六）大型商业综合体商户经营区域和布局违反平面布置、防火分区、安全疏散等消防安全要求；
（七）违规占用医疗机构和养老、康复、托管等服务机构避难间。
在高层建筑、人防工程和普通地下室内生产、经营、储存易燃易爆危险品的，依法采取本条例规定的临时查封、扣押等措施，处五千元以上五万元以下罚款。
-/

/-- 1 号「一万元以上三万元以下罚款」、2 号「五千元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount96 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset96 (fen : Nat) :
    (amount96 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount96 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount96, decide_eq_true_eq] <;> omega

example : (amount96 1 999999, amount96 1 1000000, amount96 1 3000000, amount96 1 3000001) =
    (false, true, true, false) := by decide
example : (amount96 2 499999, amount96 2 500000, amount96 2 5000000, amount96 2 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十七条
第九十七条　违反本条例规定停放电动自行车、为电动自行车充电，或者携带电动自行车、充电电池进入电梯轿厢的，责令改正；拒不改正的，对单位处二千元以上一万元以下罚款；对个人处五百元以上一千元以下罚款。
-/

/-- 1 号「二千元以上一万元以下罚款」、2 号「五百元以上一千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount97 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 2 => decide (500 * 100 ≤ fen ∧ fen ≤ 1000 * 100)
  | _ => false

theorem offset97 (fen : Nat) :
    (amount97 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000) ∧
    (amount97 2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount97, decide_eq_true_eq] <;> omega

example : (amount97 1 199999, amount97 1 200000, amount97 1 1000000, amount97 1 1000001) =
    (false, true, true, false) := by decide
example : (amount97 2 49999, amount97 2 50000, amount97 2 100000, amount97 2 100001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十八条
第九十八条　不可移动文物、历史建筑的管理使用人违反本条例规定，有下列行为之一的，责令改正，处五千元以上五万元以下罚款：
（一）未按照消防安全规定设置禁止烟火标志；
（二）在宗教场所进行点灯、烧纸、焚香等宗教活动，未采取有效防火措施；
（三）在保护范围内存放易燃可燃物品；
（四）未按照消防安全规定安装避雷设施、设置消防通道和消防供水。
-/

/-- 1 号「五千元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount98 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset98 (fen : Nat) :
    (amount98 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  all_goals simp only [amount98, decide_eq_true_eq] <;> omega

example : (amount98 1 499999, amount98 1 500000, amount98 1 5000000, amount98 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十九条
第九十九条　食品生产加工、餐饮服务企业和有食堂的单位未按照有关规定对集烟罩、排油烟管道等集排油烟设施进行清洗的，责令改正，可以处一千元以上五千元以下罚款；造成火灾的，处一万元以上三万元以下罚款。
-/

/-- 1 号「一千元以上五千元以下罚款」、2 号「一万元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount99 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset99 (fen : Nat) :
    (amount99 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000) ∧
    (amount99 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount99, decide_eq_true_eq] <;> omega

example : (amount99 1 99999, amount99 1 100000, amount99 1 500000, amount99 1 500001) =
    (false, true, true, false) := by decide
example : (amount99 2 999999, amount99 2 1000000, amount99 2 3000000, amount99 2 3000001) =
    (false, true, true, false) := by decide

/- 原文 · 第一百条
第一百条　消防技术服务机构未制定管理制度和服务质量规范，或者未通过信息管理系统真实、准确、完整记录服务情况的，责令改正，处二千元以上一万元以下罚款。
-/

/-- 1 号「二千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount100 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset100 (fen : Nat) :
    (amount100 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000) := by
  all_goals simp only [amount100, decide_eq_true_eq] <;> omega

example : (amount100 1 199999, amount100 1 200000, amount100 1 1000000, amount100 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第八十五条
第八十五条　规划和自然资源、住房城乡建设、消防监管部门应当优化消防审批协同机制。
住房城乡建设部门应当将经规划和自然资源部门审查合格的特殊建设工程消防设计文件及审查意见，以及涉及消防的建设工程竣工图纸，作为消防验收、备案和抽查的依据，按照图纸验收；消防监管部门应当将住房城乡建设部门的消防验收结果作为公众聚集场所投入使用、营业前消防安全检查的依据，不再检查消防验收内容。城市更新中既有建筑改造工程的消防设计审查验收，按照本市有关规定执行。
住房城乡建设部门办理消防验收可以会同消防监管部门同步实施公众聚集场所投入使用、营业前消防安全检查。具体办法由市住房城乡建设、消防监管部门制定。
消防设计审查，消防验收、备案和抽查，公众聚集场所投入使用、营业前消防安全检查，应当自受理之日起七个工作日内告知办理结果。
-/

/-- 1 号「自受理之日起七个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft85 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (7 - (elapsed : Int))
  | _, _ => none

theorem notOverdue85 (elapsed : Nat) :
    ((∃ r : Int, daysLeft85 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 7) := by
  all_goals simp [daysLeft85] <;> omega

example : (daysLeft85 1 true 6, daysLeft85 1 true 7, daysLeft85 1 true 8, daysLeft85 1 false 7) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市消防条例»
