import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第三条（节选）　制定和实施城乡规划，应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，体现科学发展的要求，遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，改善生态环境，保护自然资源和人文资源，保护历史文化遗产，保持地方特色和传统风貌，防止污染和其他公害，并符合区域人口发展、国防建设、防灾减灾和公共卫生、公共安全的需要，建设服务功能完善、辐射带动力强的现代化首府城市。
明确要求的主语或事项与履行记录
-/
def check_24cb41f81f3e_3 : Rule :=
  ⟨"制定和实施城乡规划，", .subject, "应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，体现科学发展的要求，遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，改善生态环境，保护自然资源和人文资源，保护历史文化遗产，保持地方特色和传统风貌，防止污染和其他公害，并符合区域人口发展、国防建设、防灾减灾和公共卫生、公共安全的需要，建设服务功能完善、辐射带动力强的现代化首府城市"⟩
theorem rule_24cb41f81f3e_3 (e : Evidence) :
    review check_24cb41f81f3e_3 e = .supports ↔ e.scope check_24cb41f81f3e_3.lead = .yes ∧
      e.subject check_24cb41f81f3e_3.lead = .yes ∧ frameMatches check_24cb41f81f3e_3 e = .yes ∧ e.excepted = .no ∧
      found check_24cb41f81f3e_3 e true = true ∧ found check_24cb41f81f3e_3 e false = false :=
  support_iff check_24cb41f81f3e_3 e
set_option maxRecDepth 4096 in
example : tests check_24cb41f81f3e_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文节选
第二十八条（节选）　行人和行驶中的车辆遇到执行急救任务的救护车和人员时，应当主动让行并提供方便。
明确要求的办理场合与履行记录
-/
def check_46212efc5109_28 : Rule :=
  ⟨"行人和行驶中的车辆遇到执行急救任务的救护车和人员时，", .event, "应当主动让行并提供方便"⟩
theorem rule_46212efc5109_28 (e : Evidence) :
    review check_46212efc5109_28 e = .supports ↔ e.scope check_46212efc5109_28.lead = .yes ∧
      e.subject check_46212efc5109_28.lead = .yes ∧ frameMatches check_46212efc5109_28 e = .yes ∧ e.excepted = .no ∧
      found check_46212efc5109_28 e true = true ∧ found check_46212efc5109_28 e false = false :=
  support_iff check_46212efc5109_28 e
example : tests check_46212efc5109_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第三十条（节选）　开发区应当贯彻落实创新驱动发展战略，因地制宜发展新质生产力，加快集聚创新资源，优化创新发展生态体系，推动创新链、产业链、资金链、人才链融合发展。
明确要求的主语或事项与履行记录
-/
def check_0cf026b22bab_30 : Rule :=
  ⟨"开发区", .subject, "应当贯彻落实创新驱动发展战略，因地制宜发展新质生产力，加快集聚创新资源，优化创新发展生态体系，推动创新链、产业链、资金链、人才链融合发展"⟩
theorem rule_0cf026b22bab_30 (e : Evidence) :
    review check_0cf026b22bab_30 e = .supports ↔ e.scope check_0cf026b22bab_30.lead = .yes ∧
      e.subject check_0cf026b22bab_30.lead = .yes ∧ frameMatches check_0cf026b22bab_30 e = .yes ∧ e.excepted = .no ∧
      found check_0cf026b22bab_30 e true = true ∧ found check_0cf026b22bab_30 e false = false :=
  support_iff check_0cf026b22bab_30 e
example : tests check_0cf026b22bab_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
