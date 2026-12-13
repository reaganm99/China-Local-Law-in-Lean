import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第八条（节选）　涉及本市行政区域特别重大事项、涉及市人民代表大会职权的事项以及法律规定由市人民代表大会制定地方性法规的事项，应当由市人民代表大会制定地方性法规。
主语或事项与履行记录
-/
def check_ddab9aed31ca_8 : Rule :=
  ⟨"涉及本市行政区域特别重大事项、涉及市人民代表大会职权的事项以及法律规定由市人民代表大会制定地方性法规的事项，", .subject, "应当由市人民代表大会制定地方性法规"⟩
theorem rule_ddab9aed31ca_8 (e : Evidence) :
    review check_ddab9aed31ca_8 e = .supports ↔ e.scope check_ddab9aed31ca_8.lead = .yes ∧
      e.subject check_ddab9aed31ca_8.lead = .yes ∧ frameMatches check_ddab9aed31ca_8 e = .yes ∧ e.excepted = .no ∧
      found check_ddab9aed31ca_8 e true = true ∧ found check_ddab9aed31ca_8 e false = false :=
  support_iff check_ddab9aed31ca_8 e
example : tests check_ddab9aed31ca_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第十二条（节选）　依照国家有关规定和环境卫生专业规划配套建设的公共厕所、垃圾转运站等环境卫生设施，应当与主体工程同时设计、同时施工、同时验收、同时交付使用，所需费用纳入建设工程概算。
主语或事项与履行记录
-/
def check_58291c31fa99_12 : Rule :=
  ⟨"依照国家有关规定和环境卫生专业规划配套建设的公共厕所、垃圾转运站等环境卫生设施，", .subject, "应当与主体工程同时设计、同时施工、同时验收、同时交付使用，所需费用纳入建设工程概算"⟩
theorem rule_58291c31fa99_12 (e : Evidence) :
    review check_58291c31fa99_12 e = .supports ↔ e.scope check_58291c31fa99_12.lead = .yes ∧
      e.subject check_58291c31fa99_12.lead = .yes ∧ frameMatches check_58291c31fa99_12 e = .yes ∧ e.excepted = .no ∧
      found check_58291c31fa99_12 e true = true ∧ found check_58291c31fa99_12 e false = false :=
  support_iff check_58291c31fa99_12 e
example : tests check_58291c31fa99_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第二十三条（节选）　道路和公共场所的清扫、冲洗除尘和垃圾收运作业，应当在规定的时间进行，减少对交通和居民生活的影响。
主语或事项与履行记录
-/
def check_58291c31fa99_23 : Rule :=
  ⟨"道路和公共场所的清扫、冲洗除尘和垃圾收运作业，", .subject, "应当在规定的时间进行，减少对交通和居民生活的影响"⟩
theorem rule_58291c31fa99_23 (e : Evidence) :
    review check_58291c31fa99_23 e = .supports ↔ e.scope check_58291c31fa99_23.lead = .yes ∧
      e.subject check_58291c31fa99_23.lead = .yes ∧ frameMatches check_58291c31fa99_23 e = .yes ∧ e.excepted = .no ∧
      found check_58291c31fa99_23 e true = true ∧ found check_58291c31fa99_23 e false = false :=
  support_iff check_58291c31fa99_23 e
example : tests check_58291c31fa99_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
