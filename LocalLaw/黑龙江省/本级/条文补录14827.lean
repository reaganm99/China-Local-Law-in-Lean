import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第二十七条（节选）　在保护范围和建设控制地带内进行的考古发掘，由省文化（文物）行政部门报国务院文物行政部门审核，经国务院批准后，组织具有考古发掘资质的单位实施。
指定事件之后的办理记录
-/
def check_65200513a5f1_27 : Rule :=
  ⟨"在保护范围和建设控制地带内进行的考古发掘，由省文化（文物）行政部门报国务院文物行政部门审核，经国务院批准", "组织具有考古发掘资质的单位实施", .after⟩
theorem rule_65200513a5f1_27 (e : Evidence) :
    recordedInPhase check_65200513a5f1_27 e = true ↔ e.sameCase = true ∧
    e.context check_65200513a5f1_27.anchor = .yes ∧ e.occurrence check_65200513a5f1_27.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_65200513a5f1_27.mode e = true :=
  timing_iff check_65200513a5f1_27 e
example : tests check_65200513a5f1_27 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第二十六条（节选）　失业保险金标准由失业保险统筹地区按照低于当地最低工资标准、高于当地城市居民最低生活保障标准20％的原则，根据当地同期城市居民人均收入、人均消费水平等情况，提出方案，报省劳动保障行政部门审核后，经省人民政府批准实施。
指定事件之后的办理记录
-/
def check_fe251720b6fc_26 : Rule :=
  ⟨"失业保险金标准由失业保险统筹地区按照低于当地最低工资标准、高于当地城市居民最低生活保障标准20％的原则，根据当地同期城市居民人均收入、人均消费水平等情况，提出方案，报省劳动保障行政部门审核", "经省人民政府批准实施", .after⟩
theorem rule_fe251720b6fc_26 (e : Evidence) :
    recordedInPhase check_fe251720b6fc_26 e = true ↔ e.sameCase = true ∧
    e.context check_fe251720b6fc_26.anchor = .yes ∧ e.occurrence check_fe251720b6fc_26.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_fe251720b6fc_26.mode e = true :=
  timing_iff check_fe251720b6fc_26 e
example : tests check_fe251720b6fc_26 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第四十条（节选）　审计组实施审计后，应当向审计机关提出审计报告。
指定事件之后的办理记录
-/
def check_b8b5bce993c6_40 : Rule :=
  ⟨"审计组实施审计", "应当向审计机关提出审计报告", .after⟩
theorem rule_b8b5bce993c6_40 (e : Evidence) :
    recordedInPhase check_b8b5bce993c6_40 e = true ↔ e.sameCase = true ∧
    e.context check_b8b5bce993c6_40.anchor = .yes ∧ e.occurrence check_b8b5bce993c6_40.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b8b5bce993c6_40.mode e = true :=
  timing_iff check_b8b5bce993c6_40 e
example : tests check_b8b5bce993c6_40 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第十四条（节选）　技术合同认定登记后，技术交易各方可以按照有关规定享受信贷、税收和奖励方面的优惠待遇。
指定事件之后的办理记录
-/
def check_67b1e7f64844_14 : Rule :=
  ⟨"技术合同认定登记", "技术交易各方可以按照有关规定享受信贷、税收和奖励方面的优惠待遇", .after⟩
theorem rule_67b1e7f64844_14 (e : Evidence) :
    recordedInPhase check_67b1e7f64844_14 e = true ↔ e.sameCase = true ∧
    e.context check_67b1e7f64844_14.anchor = .yes ∧ e.occurrence check_67b1e7f64844_14.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_67b1e7f64844_14.mode e = true :=
  timing_iff check_67b1e7f64844_14 e
example : tests check_67b1e7f64844_14 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第十九条（节选）　技术合同实施后，技术出让方可以从该项目的净收入中提取10%---40%的技术贸易奖酬金，奖励从事该项工作的有关人员。
指定事件之后的办理记录
-/
def check_67b1e7f64844_19 : Rule :=
  ⟨"技术合同实施", "技术出让方可以从该项目的净收入中提取10%---40%的技术贸易奖酬金，奖励从事该项工作的有关人员", .after⟩
theorem rule_67b1e7f64844_19 (e : Evidence) :
    recordedInPhase check_67b1e7f64844_19 e = true ↔ e.sameCase = true ∧
    e.context check_67b1e7f64844_19.anchor = .yes ∧ e.occurrence check_67b1e7f64844_19.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_67b1e7f64844_19.mode e = true :=
  timing_iff check_67b1e7f64844_19 e
example : tests check_67b1e7f64844_19 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第十七条（节选）　合作区内的企业变更经营范围、合并、分立、迁移、歇业以及终止，经原审批机关同意后，按照规定办理手续。
指定事件之后的办理记录
-/
def check_dbb87c3a9025_17 : Rule :=
  ⟨"合作区内的企业变更经营范围、合并、分立、迁移、歇业以及终止，经原审批机关同意", "按照规定办理手续", .after⟩
theorem rule_dbb87c3a9025_17 (e : Evidence) :
    recordedInPhase check_dbb87c3a9025_17 e = true ↔ e.sameCase = true ∧
    e.context check_dbb87c3a9025_17.anchor = .yes ∧ e.occurrence check_dbb87c3a9025_17.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_dbb87c3a9025_17.mode e = true :=
  timing_iff check_dbb87c3a9025_17 e
example : tests check_dbb87c3a9025_17 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
