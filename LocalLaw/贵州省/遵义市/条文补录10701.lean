import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第二十四条（节选）　海龙屯保护范围内经批准进行的拆迁、基础设施改造、植树造林等涉及深挖的作业，应当由海龙屯管理机构委托具备考古发掘资质的专业单位先行考古勘探。
主语或事项与履行记录
-/
def check_8fba0bbacc4f_24 : Rule :=
  ⟨"海龙屯保护范围内经批准进行的拆迁、基础设施改造、植树造林等涉及深挖的作业，", .subject, "应当由海龙屯管理机构委托具备考古发掘资质的专业单位先行考古勘探"⟩
theorem rule_8fba0bbacc4f_24 (e : Evidence) :
    review check_8fba0bbacc4f_24 e = .supports ↔ e.scope check_8fba0bbacc4f_24.lead = .yes ∧
      e.subject check_8fba0bbacc4f_24.lead = .yes ∧ frameMatches check_8fba0bbacc4f_24 e = .yes ∧ e.excepted = .no ∧
      found check_8fba0bbacc4f_24 e true = true ∧ found check_8fba0bbacc4f_24 e false = false :=
  support_iff check_8fba0bbacc4f_24 e
example : tests check_8fba0bbacc4f_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第三十一条（节选）　在湘江河湖管理范围内修建涉水建筑物、构筑物，应当依法办理相关批准手续，符合国家规定的防洪标准和有关技术要求。
主语或事项与履行记录
-/
def check_1c72648fcff6_31 : Rule :=
  ⟨"在湘江河湖管理范围内修建涉水建筑物、构筑物，", .subject, "应当依法办理相关批准手续，符合国家规定的防洪标准和有关技术要求"⟩
theorem rule_1c72648fcff6_31 (e : Evidence) :
    review check_1c72648fcff6_31 e = .supports ↔ e.scope check_1c72648fcff6_31.lead = .yes ∧
      e.subject check_1c72648fcff6_31.lead = .yes ∧ frameMatches check_1c72648fcff6_31 e = .yes ∧ e.excepted = .no ∧
      found check_1c72648fcff6_31 e true = true ∧ found check_1c72648fcff6_31 e false = false :=
  support_iff check_1c72648fcff6_31 e
example : tests check_1c72648fcff6_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
