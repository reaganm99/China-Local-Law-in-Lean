import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第十六条（节选）　市、县（区）人民政府应当根据产业和区域发展需要建立科技创新公共服务平台，为企业科技创新提供技术研究开发、信息咨询、成果转化等服务，逐步构建创新创业、办公空间和人才安居支持体系。
主语或事项与履行记录
-/
def check_4d6c492a59f3_16 : Rule :=
  ⟨"市、县（区）人民政府", .subject, "应当根据产业和区域发展需要建立科技创新公共服务平台，为企业科技创新提供技术研究开发、信息咨询、成果转化等服务，逐步构建创新创业、办公空间和人才安居支持体系"⟩
theorem rule_4d6c492a59f3_16 (e : Evidence) :
    review check_4d6c492a59f3_16 e = .supports ↔ e.scope check_4d6c492a59f3_16.lead = .yes ∧
      e.subject check_4d6c492a59f3_16.lead = .yes ∧ frameMatches check_4d6c492a59f3_16 e = .yes ∧ e.excepted = .no ∧
      found check_4d6c492a59f3_16 e true = true ∧ found check_4d6c492a59f3_16 e false = false :=
  support_iff check_4d6c492a59f3_16 e
example : tests check_4d6c492a59f3_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第十条（节选）　原已建设仍在使用的临时供气装置应当逐步接入管道燃气管网。
主语或事项与履行记录
-/
def check_481862debaf4_10 : Rule :=
  ⟨"原已建设仍在使用的临时供气装置", .subject, "应当逐步接入管道燃气管网"⟩
theorem rule_481862debaf4_10 (e : Evidence) :
    review check_481862debaf4_10 e = .supports ↔ e.scope check_481862debaf4_10.lead = .yes ∧
      e.subject check_481862debaf4_10.lead = .yes ∧ frameMatches check_481862debaf4_10 e = .yes ∧ e.excepted = .no ∧
      found check_481862debaf4_10 e true = true ∧ found check_481862debaf4_10 e false = false :=
  support_iff check_481862debaf4_10 e
example : tests check_481862debaf4_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第十一条（节选）　新建、改建、扩建用于生产、储存、装卸燃气的设施建设工程应当进行安全评价，并按照国家安全评价标准进行验收。
主语或事项与履行记录
-/
def check_481862debaf4_11 : Rule :=
  ⟨"新建、改建、扩建用于生产、储存、装卸燃气的设施建设工程", .subject, "应当进行安全评价，并按照国家安全评价标准进行验收"⟩
theorem rule_481862debaf4_11 (e : Evidence) :
    review check_481862debaf4_11 e = .supports ↔ e.scope check_481862debaf4_11.lead = .yes ∧
      e.subject check_481862debaf4_11.lead = .yes ∧ frameMatches check_481862debaf4_11 e = .yes ∧ e.excepted = .no ∧
      found check_481862debaf4_11 e true = true ∧ found check_481862debaf4_11 e false = false :=
  support_iff check_481862debaf4_11 e
example : tests check_481862debaf4_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
