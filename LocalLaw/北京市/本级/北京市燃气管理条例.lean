import Std

/- 《北京市燃气管理条例》
国家库镜像公布日 2020-09-25，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市燃气管理条例»

/- 原文 · 第五十五条
第五十五条　违反本条例第十六条第一款规定，未取得燃气经营许可从事燃气经营活动的，由城市管理综合执法部门责令停止违法行为，处五万元以上五十万元以下罚款；有违法所得的，没收违法所得。
违反本条例第十六条第二款、第四款规定，燃气供应企业不符合燃气经营许可条件要求，或者不按照燃气经营许可决定的要求从事燃气经营活动的，由城市管理综合执法部门责令限期改正，处三万元以上二十万元以下罚款，有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证。
-/

/-- 1 号「五万元以上五十万元以下罚款」、2 号「三万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount55 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | 2 => decide (30000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset55 (fen : Nat) :
    (amount55 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) ∧
    (amount55 2 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 17000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount55, decide_eq_true_eq] <;> omega

example : (amount55 1 4999999, amount55 1 5000000, amount55 1 50000000, amount55 1 50000001) =
    (false, true, true, false) := by decide
example : (amount55 2 2999999, amount55 2 3000000, amount55 2 20000000, amount55 2 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十七条
第五十七条　燃气供应企业违反本条例第二十条，第二十一条第一款，第二十二条，第二十三条，第二十四条，第二十五条第一款和第二款，第二十六条第一款第（一）项、第（四）项至第（六）项，第三十一条规定的，由城市管理综合执法部门责令限期改正，处二万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证。
违反本条例第二十六条第一款第（二）项规定，未对使用的气瓶进行维护、保养，或者未按照规定将气瓶送检验机构进行检验的，由市场监督管理部门责令限期改正；逾期未改正的，责令停止使用，处一万元以上十万元以下罚款。
违反本条例第二十六条第一款第（三）项规定，充装非自有产权气瓶的，由市场监督管理部门责令改正，处一万元以上三万元以下罚款；情节严重的，暂停充装，直至吊销其充装许可证；使用未经检验、检验不合格或者已经报废的气瓶的，由市场监督管理部门责令停止使用，处三万元以上三十万元以下罚款。
-/

/-- 1 号「二万元以上十万元以下罚款」、2 号「一万元以上十万元以下罚款」、3 号「一万元以上三万元以下罚款」、4 号「三万元以上三十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount57 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 4 => decide (30000 * 100 ≤ fen ∧ fen ≤ 300000 * 100)
  | _ => false

theorem offset57 (fen : Nat) :
    (amount57 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) ∧
    (amount57 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount57 3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount57 4 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount57, decide_eq_true_eq] <;> omega

example : (amount57 1 1999999, amount57 1 2000000, amount57 1 10000000, amount57 1 10000001) =
    (false, true, true, false) := by decide
example : (amount57 2 999999, amount57 2 1000000, amount57 2 10000000, amount57 2 10000001) =
    (false, true, true, false) := by decide
example : (amount57 3 999999, amount57 3 1000000, amount57 3 3000000, amount57 3 3000001) =
    (false, true, true, false) := by decide
example : (amount57 4 2999999, amount57 4 3000000, amount57 4 30000000, amount57 4 30000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十九条
第五十九条　违反本条例第二十七条第一款规定，未安装、使用符合要求的燃气燃烧器具及其连接管、燃气泄漏报警装置的，由城市管理综合执法部门责令限期改正；逾期不改正的，对非居民用户处二万元以上十万元以下罚款。
-/

/-- 1 号「二万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount59 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset59 (fen : Nat) :
    (amount59 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount59, decide_eq_true_eq] <;> omega

example : (amount59 1 1999999, amount59 1 2000000, amount59 1 10000000, amount59 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十条
第六十条　非居民用户有本条例第三十条规定情形之一的，由城市管理综合执法部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款。
居民用户有本条例第三十条第一款第（一）项至第（九）项、第（十一）项、第（十二）项情形之一的，由城市管理综合执法部门责令限期改正；逾期不改正的，处一千元以下罚款。
-/

/-- 1 号「二万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount60 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset60 (fen : Nat) :
    (amount60 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount60, decide_eq_true_eq] <;> omega

example : (amount60 1 1999999, amount60 1 2000000, amount60 1 10000000, amount60 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十一条
第六十一条　违反本条例第三十三条第一款规定，管道燃气供应企业未按照规范维修、安装、改装、移动或者拆除居民用户专有部分的燃气设施的，由城市管理综合执法部门责令限期改正，处二万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证。
-/

/-- 1 号「二万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount61 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset61 (fen : Nat) :
    (amount61 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount61, decide_eq_true_eq] <;> omega

example : (amount61 1 1999999, amount61 1 2000000, amount61 1 10000000, amount61 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十二条
第六十二条　违反本条例第三十六条规定，单位侵占、毁损，擅自拆除、改装、安装、移动燃气设施或者不按照燃气设施改动许可的要求实施作业的，由城市管理综合执法部门责令限期改正，恢复原状或者采取其他补救措施，处五万元以上十万元以下罚款。
个人擅自拆除、改装、安装或者移动户内管道燃气设施的，由城市管理综合执法部门责令限期改正；逾期不改正的，处一千元以下罚款；侵占、毁损，擅自拆除、改装、安装或者移动户外燃气设施的，处五千元以上五万元以下罚款。
存在安全隐患的，城市管理综合执法部门可以指定燃气供应企业代为采取改正措施，相关费用由当事人承担。
-/

/-- 1 号「五万元以上十万元以下罚款」、2 号「五千元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount62 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset62 (fen : Nat) :
    (amount62 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount62 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount62, decide_eq_true_eq] <;> omega

example : (amount62 1 4999999, amount62 1 5000000, amount62 1 10000000, amount62 1 10000001) =
    (false, true, true, false) := by decide
example : (amount62 2 499999, amount62 2 500000, amount62 2 5000000, amount62 2 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十三条
第六十三条　违反本条例第三十七条第一款规定，建设单位未发布施工作业信息，或者燃气供应企业未及时就地下管道燃气设施情况及时告知建设单位的，由城市管理综合执法部门责令限期改正，处五万元以上十万元以下罚款。
违反本条例第三十七条第二款规定，由城市管理综合执法部门责令限期改正，对建设单位处一万元以上十万元以下罚款。
-/

/-- 1 号「五万元以上十万元以下罚款」、2 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount63 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset63 (fen : Nat) :
    (amount63 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount63 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount63, decide_eq_true_eq] <;> omega

example : (amount63 1 4999999, amount63 1 5000000, amount63 1 10000000, amount63 1 10000001) =
    (false, true, true, false) := by decide
example : (amount63 2 999999, amount63 2 1000000, amount63 2 10000000, amount63 2 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十四条
第六十四条　违反本条例第三十八条第一款规定，施工单位未按照安全保护方案进行施工的，由城市管理综合执法部门责令限期改正，处一万元以上十万元以下罚款。
-/

/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount64 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset64 (fen : Nat) :
    (amount64 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount64, decide_eq_true_eq] <;> omega

example : (amount64 1 999999, amount64 1 1000000, amount64 1 10000000, amount64 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十五条
第六十五条　违反本条例第三十九条第一款规定，燃气供应企业未按照安全监护协议的约定履行监护职责并进行现场指导的，由应急管理部门责令限期改正，处五万元以上十万元以下罚款。
-/

/-- 1 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount65 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset65 (fen : Nat) :
    (amount65 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount65, decide_eq_true_eq] <;> omega

example : (amount65 1 4999999, amount65 1 5000000, amount65 1 10000000, amount65 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十六条
第六十六条　有本条例第四十一条第二款第（一）项规定情形的，依照有关城乡规划的法律、法规进行处罚。
有本条例第四十一条第二款第（二）项至第（四）项规定情形之一的，由城市管理综合执法部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款。
有本条例第四十一条第二款第（五）项规定情形的，由城市管理综合执法部门责令限期改正，恢复原状，处五千元以下罚款。
-/

/-- 1 号「五万元以上十万元以下罚款」、2 号「五千元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount66 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset66 (fen : Nat) :
    (amount66 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount66 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount66, decide_eq_true_eq] <;> omega

example : (amount66 1 4999999, amount66 1 5000000, amount66 1 10000000, amount66 1 10000001) =
    (false, true, true, false) := by decide
example : (amount66 2 499999, amount66 2 500000, amount66 2 5000000, amount66 2 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第十六条
第十六条　在本市行政区域内从事燃气经营活动的，应当取得区城市管理部门颁发的燃气经营许可证。
取得燃气经营许可证应当具备下列条件：
（一）经依法登记的企业，并符合燃气发展规划的要求；
（二）有稳定和符合国家标准的燃气气源，并建立燃气气质检测制度；
（三）经营场所、燃气设施符合国家和本市的有关规定；场站内安装公共图像视频信息系统，并与有关部门联网，保持系统正常运行；
（四）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；
（五）具有与业务规模相适应的偿债和抗风险能力；
（六）有完善的经营管理体系和安全管理制度；
（七）有健全的燃气应急预案，具有与供气规模相适应的抢险能力；
（八）有安全评价机构出具的安全评价报告，并达到安全运行的要求；
（九）从事瓶装液化石油气供应经营活动的企业应当建立气瓶档案管理制度，其中从事充装作业的企业还应当建立气瓶充装质量保证体系，并具有残液回收处置措施。
区城市管理部门应当自受理燃气经营许可申请之日起十二个工作日内作出行政许可决定。
燃气供应企业应当按照燃气经营许可决定的要求从事经营活动。
-/

/-- 1 号「自受理燃气经营许可申请之日起十二个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft16 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (12 - (elapsed : Int))
  | _, _ => none

theorem notOverdue16 (elapsed : Nat) :
    ((∃ r : Int, daysLeft16 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 12) := by
  all_goals simp [daysLeft16] <;> omega

example : (daysLeft16 1 true 11, daysLeft16 1 true 12, daysLeft16 1 true 13, daysLeft16 1 false 12) =
    (some 1, some 0, some (-1), none) := by decide

/- 原文 · 第三十六条
第三十六条　任何单位和个人不得侵占、毁损，擅自拆除、改装、安装或者移动燃气设施。
燃气供应企业对燃气门站、储配站、区域性调压站、燃气供应站、市政燃气管道等燃气设施进行拆除、改造、迁移的，应当到区城市管理部门办理燃气设施改动行政许可手续。
燃气供应企业改动燃气设施，应当符合下列条件：
（一）有改动燃气设施的申请报告；
（二）改动后的燃气设施符合燃气发展规划、安全等有关规定；
（三）有安全施工的组织、设计和实施方案；
（四）有安全防护及不影响燃气用户安全、正常用气的措施；
（五）法律、法规和规章规定的其他条件。
区城市管理部门应当自受理燃气设施改动申请之日起十二个工作日内，依照法定程序作出行政许可决定。
燃气供应企业应当按照行政许可决定的要求实施作业。
-/

/-- 1 号「自受理燃气设施改动申请之日起十二个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft36 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (12 - (elapsed : Int))
  | _, _ => none

theorem notOverdue36 (elapsed : Nat) :
    ((∃ r : Int, daysLeft36 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 12) := by
  all_goals simp [daysLeft36] <;> omega

example : (daysLeft36 1 true 11, daysLeft36 1 true 12, daysLeft36 1 true 13, daysLeft36 1 false 12) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市燃气管理条例»
