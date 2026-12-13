import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第六条（节选）　地方立法应当坚持依法立法，符合宪法的规定、原则和精神，依照法定的权限和程序，不同宪法、法律、行政法规和本省的地方性法规相抵触，从国家整体利益出发，维护社会主义法制的统一、尊严、权威。
主语或事项与履行记录
-/
def check_3ff67212623f_6 : Rule :=
  ⟨"地方立法", .subject, "应当坚持依法立法，符合宪法的规定、原则和精神，依照法定的权限和程序，不同宪法、法律、行政法规和本省的地方性法规相抵触，从国家整体利益出发，维护社会主义法制的统一、尊严、权威"⟩
theorem rule_3ff67212623f_6 (e : Evidence) :
    review check_3ff67212623f_6 e = .supports ↔ e.scope check_3ff67212623f_6.lead = .yes ∧
      e.subject check_3ff67212623f_6.lead = .yes ∧ frameMatches check_3ff67212623f_6 e = .yes ∧ e.excepted = .no ∧
      found check_3ff67212623f_6 e true = true ∧ found check_3ff67212623f_6 e false = false :=
  support_iff check_3ff67212623f_6 e
example : tests check_3ff67212623f_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第三十六条（节选）　乘坐城市公共汽车应当主动购票或者出示有效乘车凭证。
主语或事项与履行记录
-/
def check_a1349aab887a_36 : Rule :=
  ⟨"乘坐城市公共汽车", .subject, "应当主动购票或者出示有效乘车凭证"⟩
theorem rule_a1349aab887a_36 (e : Evidence) :
    review check_a1349aab887a_36 e = .supports ↔ e.scope check_a1349aab887a_36.lead = .yes ∧
      e.subject check_a1349aab887a_36.lead = .yes ∧ frameMatches check_a1349aab887a_36 e = .yes ∧ e.excepted = .no ∧
      found check_a1349aab887a_36 e true = true ∧ found check_a1349aab887a_36 e false = false :=
  support_iff check_a1349aab887a_36 e
example : tests check_a1349aab887a_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第四十七条（节选）　餐厨垃圾应当统一收集、运输，集中处置，鼓励减少餐厨垃圾的产生，推进餐厨垃圾的无害化处理和资源化利用。
主语或事项与履行记录
-/
def check_efa1d446a626_47 : Rule :=
  ⟨"餐厨垃圾", .subject, "应当统一收集、运输，集中处置，鼓励减少餐厨垃圾的产生，推进餐厨垃圾的无害化处理和资源化利用"⟩
theorem rule_efa1d446a626_47 (e : Evidence) :
    review check_efa1d446a626_47 e = .supports ↔ e.scope check_efa1d446a626_47.lead = .yes ∧
      e.subject check_efa1d446a626_47.lead = .yes ∧ frameMatches check_efa1d446a626_47 e = .yes ∧ e.excepted = .no ∧
      found check_efa1d446a626_47 e true = true ∧ found check_efa1d446a626_47 e false = false :=
  support_iff check_efa1d446a626_47 e
example : tests check_efa1d446a626_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第十八条（节选）　对不可移动红色文化遗存建设控制地带内已经存在的与红色文化遗存历史风貌不相协调的建（构）筑物，应当依法逐步改造或者拆除。
主语或事项与履行记录
-/
def check_79bd50ab3973_18 : Rule :=
  ⟨"对不可移动红色文化遗存建设控制地带内已经存在的与红色文化遗存历史风貌不相协调的建（构）筑物，", .subject, "应当依法逐步改造或者拆除"⟩
theorem rule_79bd50ab3973_18 (e : Evidence) :
    review check_79bd50ab3973_18 e = .supports ↔ e.scope check_79bd50ab3973_18.lead = .yes ∧
      e.subject check_79bd50ab3973_18.lead = .yes ∧ frameMatches check_79bd50ab3973_18 e = .yes ∧ e.excepted = .no ∧
      found check_79bd50ab3973_18 e true = true ∧ found check_79bd50ab3973_18 e false = false :=
  support_iff check_79bd50ab3973_18 e
example : tests check_79bd50ab3973_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文节选
第十五条（节选）　保护范围内的旅游设施、服务网点应当统一规划、合理布局、规范设置，符合保护自然资源、生态环境的需求。
主语或事项与履行记录
-/
def check_720f7a871de1_15 : Rule :=
  ⟨"保护范围内的旅游设施、服务网点", .subject, "应当统一规划、合理布局、规范设置，符合保护自然资源、生态环境的需求"⟩
theorem rule_720f7a871de1_15 (e : Evidence) :
    review check_720f7a871de1_15 e = .supports ↔ e.scope check_720f7a871de1_15.lead = .yes ∧
      e.subject check_720f7a871de1_15.lead = .yes ∧ frameMatches check_720f7a871de1_15 e = .yes ∧ e.excepted = .no ∧
      found check_720f7a871de1_15 e true = true ∧ found check_720f7a871de1_15 e false = false :=
  support_iff check_720f7a871de1_15 e
example : tests check_720f7a871de1_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
