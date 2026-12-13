import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第二十条（节选）　市、县（市、区）教育主管部门应当会同发展和改革、财政等部门，根据入学需求，按照中小学校、幼儿园布局规划，提出中小学校、幼儿园年度建设计划，报请本级人民政府批准后列入政府投资建设计划。
主语或事项与履行记录
-/
def check_190ef75e96d2_20 : Rule :=
  ⟨"市、县（市、区）教育主管部门", .subject, "应当会同发展和改革、财政等部门，根据入学需求，按照中小学校、幼儿园布局规划，提出中小学校、幼儿园年度建设计划，报请本级人民政府批准后列入政府投资建设计划"⟩
theorem rule_190ef75e96d2_20 (e : Evidence) :
    review check_190ef75e96d2_20 e = .supports ↔ e.scope check_190ef75e96d2_20.lead = .yes ∧
      e.subject check_190ef75e96d2_20.lead = .yes ∧ frameMatches check_190ef75e96d2_20 e = .yes ∧ e.excepted = .no ∧
      found check_190ef75e96d2_20 e true = true ∧ found check_190ef75e96d2_20 e false = false :=
  support_iff check_190ef75e96d2_20 e
example : tests check_190ef75e96d2_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第十一条（节选）　原行政主管部门的行政管理职责，应当依法继续履行。
主语或事项与履行记录
-/
def check_510eb21a9bfa_11 : Rule :=
  ⟨"原行政主管部门的行政管理职责，", .subject, "应当依法继续履行"⟩
theorem rule_510eb21a9bfa_11 (e : Evidence) :
    review check_510eb21a9bfa_11 e = .supports ↔ e.scope check_510eb21a9bfa_11.lead = .yes ∧
      e.subject check_510eb21a9bfa_11.lead = .yes ∧ frameMatches check_510eb21a9bfa_11 e = .yes ∧ e.excepted = .no ∧
      found check_510eb21a9bfa_11 e true = true ∧ found check_510eb21a9bfa_11 e false = false :=
  support_iff check_510eb21a9bfa_11 e
example : tests check_510eb21a9bfa_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第十六条（节选）　邻里之间应当和睦相处、互帮互助，相互尊重文化习俗，合理使用公共空间、设施、设备。
主语或事项与履行记录
-/
def check_8f3d0a0a6e65_16 : Rule :=
  ⟨"邻里之间", .subject, "应当和睦相处、互帮互助，相互尊重文化习俗，合理使用公共空间、设施、设备"⟩
theorem rule_8f3d0a0a6e65_16 (e : Evidence) :
    review check_8f3d0a0a6e65_16 e = .supports ↔ e.scope check_8f3d0a0a6e65_16.lead = .yes ∧
      e.subject check_8f3d0a0a6e65_16.lead = .yes ∧ frameMatches check_8f3d0a0a6e65_16 e = .yes ∧ e.excepted = .no ∧
      found check_8f3d0a0a6e65_16 e true = true ∧ found check_8f3d0a0a6e65_16 e false = false :=
  support_iff check_8f3d0a0a6e65_16 e
example : tests check_8f3d0a0a6e65_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第九条（节选）　市、县（市、区）文物行政主管部门、自然资源和规划部门、住房和城乡建设部门，应当将本行政区域内的不可移动文物以及具有较高历史文化价值和鲜明地域特色的农业遗产、工业遗产、商业老字号、传统村落、革命文物、历史文化街区和村镇等，纳入保护名录，设立保护标志，制定保护措施。
主语或事项与履行记录
-/
def check_c1b4f83ac9bc_9 : Rule :=
  ⟨"市、县（市、区）文物行政主管部门、自然资源和规划部门、住房和城乡建设部门，", .subject, "应当将本行政区域内的不可移动文物以及具有较高历史文化价值和鲜明地域特色的农业遗产、工业遗产、商业老字号、传统村落、革命文物、历史文化街区和村镇等，纳入保护名录，设立保护标志，制定保护措施"⟩
theorem rule_c1b4f83ac9bc_9 (e : Evidence) :
    review check_c1b4f83ac9bc_9 e = .supports ↔ e.scope check_c1b4f83ac9bc_9.lead = .yes ∧
      e.subject check_c1b4f83ac9bc_9.lead = .yes ∧ frameMatches check_c1b4f83ac9bc_9 e = .yes ∧ e.excepted = .no ∧
      found check_c1b4f83ac9bc_9 e true = true ∧ found check_c1b4f83ac9bc_9 e false = false :=
  support_iff check_c1b4f83ac9bc_9 e
example : tests check_c1b4f83ac9bc_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文节选
第十四条（节选）　在用电梯轿厢、井道、机房和机器设备间等地应当实现通信信号覆盖。
主语或事项与履行记录
-/
def check_21708708c562_14 : Rule :=
  ⟨"在用电梯轿厢、井道、机房和机器设备间等地", .subject, "应当实现通信信号覆盖"⟩
theorem rule_21708708c562_14 (e : Evidence) :
    review check_21708708c562_14 e = .supports ↔ e.scope check_21708708c562_14.lead = .yes ∧
      e.subject check_21708708c562_14.lead = .yes ∧ frameMatches check_21708708c562_14 e = .yes ∧ e.excepted = .no ∧
      found check_21708708c562_14 e true = true ∧ found check_21708708c562_14 e false = false :=
  support_iff check_21708708c562_14 e
example : tests check_21708708c562_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
