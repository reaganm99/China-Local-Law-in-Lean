import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第十二条（节选）　有关部门组织编制或者修改相关规划时，应当优先满足全域旅游发展需要，在土地利用、基础设施、公共服务设施等方面促进旅游项目、旅游设施、服务要素等发展，合理预留旅游发展空间。
办理场合与履行记录
-/
def check_a4761baa7bf7_12 : Rule :=
  ⟨"有关部门组织编制或者修改相关规划时，", .event, "应当优先满足全域旅游发展需要，在土地利用、基础设施、公共服务设施等方面促进旅游项目、旅游设施、服务要素等发展，合理预留旅游发展空间"⟩
theorem rule_a4761baa7bf7_12 (e : Evidence) :
    review check_a4761baa7bf7_12 e = .supports ↔ e.scope check_a4761baa7bf7_12.lead = .yes ∧
      e.subject check_a4761baa7bf7_12.lead = .yes ∧ frameMatches check_a4761baa7bf7_12 e = .yes ∧ e.excepted = .no ∧
      found check_a4761baa7bf7_12 e true = true ∧ found check_a4761baa7bf7_12 e false = false :=
  support_iff check_a4761baa7bf7_12 e
example : tests check_a4761baa7bf7_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第十五条（节选）　开发旅游资源、建设旅游项目和旅游设施，应当符合全域旅游发展规划。
主语或事项与履行记录
-/
def check_a4761baa7bf7_15 : Rule :=
  ⟨"开发旅游资源、建设旅游项目和旅游设施，", .subject, "应当符合全域旅游发展规划"⟩
theorem rule_a4761baa7bf7_15 (e : Evidence) :
    review check_a4761baa7bf7_15 e = .supports ↔ e.scope check_a4761baa7bf7_15.lead = .yes ∧
      e.subject check_a4761baa7bf7_15.lead = .yes ∧ frameMatches check_a4761baa7bf7_15 e = .yes ∧ e.excepted = .no ∧
      found check_a4761baa7bf7_15 e true = true ∧ found check_a4761baa7bf7_15 e false = false :=
  support_iff check_a4761baa7bf7_15 e
example : tests check_a4761baa7bf7_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第四十四条（节选）　道路、车站、景区（点）及其他城市设施，应当设置标准的通用旅游标识、标牌,建设无障碍设施，推进无线局域网络全覆盖。
主语或事项与履行记录
-/
def check_a4761baa7bf7_44 : Rule :=
  ⟨"道路、车站、景区（点）及其他城市设施，", .subject, "应当设置标准的通用旅游标识、标牌,建设无障碍设施，推进无线局域网络全覆盖"⟩
theorem rule_a4761baa7bf7_44 (e : Evidence) :
    review check_a4761baa7bf7_44 e = .supports ↔ e.scope check_a4761baa7bf7_44.lead = .yes ∧
      e.subject check_a4761baa7bf7_44.lead = .yes ∧ frameMatches check_a4761baa7bf7_44 e = .yes ∧ e.excepted = .no ∧
      found check_a4761baa7bf7_44 e true = true ∧ found check_a4761baa7bf7_44 e false = false :=
  support_iff check_a4761baa7bf7_44 e
example : tests check_a4761baa7bf7_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
