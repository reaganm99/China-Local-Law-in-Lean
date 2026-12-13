import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第九条（节选）　配套建设的农贸市场项目，应当与主体项目同步设计、同步建设、同步竣工验收、同步交付使用。
主语或事项与履行记录
-/
def check_70c63090629f_9 : Rule :=
  ⟨"配套建设的农贸市场项目，", .subject, "应当与主体项目同步设计、同步建设、同步竣工验收、同步交付使用"⟩
theorem rule_70c63090629f_9 (e : Evidence) :
    review check_70c63090629f_9 e = .supports ↔ e.scope check_70c63090629f_9.lead = .yes ∧
      e.subject check_70c63090629f_9.lead = .yes ∧ frameMatches check_70c63090629f_9 e = .yes ∧ e.excepted = .no ∧
      found check_70c63090629f_9 e true = true ∧ found check_70c63090629f_9 e false = false :=
  support_iff check_70c63090629f_9 e
example : tests check_70c63090629f_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第二十条（节选）　新建管线和改造管线应当入地铺设。
主语或事项与履行记录
-/
def check_aff1c7d77bbf_20 : Rule :=
  ⟨"新建管线和改造管线", .subject, "应当入地铺设"⟩
theorem rule_aff1c7d77bbf_20 (e : Evidence) :
    review check_aff1c7d77bbf_20 e = .supports ↔ e.scope check_aff1c7d77bbf_20.lead = .yes ∧
      e.subject check_aff1c7d77bbf_20.lead = .yes ∧ frameMatches check_aff1c7d77bbf_20 e = .yes ∧ e.excepted = .no ∧
      found check_aff1c7d77bbf_20 e true = true ∧ found check_aff1c7d77bbf_20 e false = false :=
  support_iff check_aff1c7d77bbf_20 e
example : tests check_aff1c7d77bbf_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第十四条（节选）　常务委员会制定、调整立法规划和年度立法计划，应当在通过前报经自治区人民代表大会常务委员会主任会议同意。
主语或事项与履行记录
-/
def check_89df44f09412_14 : Rule :=
  ⟨"常务委员会制定、调整立法规划和年度立法计划，", .subject, "应当在通过前报经自治区人民代表大会常务委员会主任会议同意"⟩
theorem rule_89df44f09412_14 (e : Evidence) :
    review check_89df44f09412_14 e = .supports ↔ e.scope check_89df44f09412_14.lead = .yes ∧
      e.subject check_89df44f09412_14.lead = .yes ∧ frameMatches check_89df44f09412_14 e = .yes ∧ e.excepted = .no ∧
      found check_89df44f09412_14 e true = true ∧ found check_89df44f09412_14 e false = false :=
  support_iff check_89df44f09412_14 e
example : tests check_89df44f09412_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贺州市龟石水库饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f
原文节选
第八条（节选）　龟石水库饮用水水源保护区和准保护区内的水资源利用应当首先满足城乡居民生活用水，兼顾防洪、灌溉、发电、生态环境调节等方面的需要，合理分配水资源。
主语或事项与履行记录
-/
def check_9547c38a30c2_8 : Rule :=
  ⟨"龟石水库饮用水水源保护区和准保护区内的水资源利用", .subject, "应当首先满足城乡居民生活用水，兼顾防洪、灌溉、发电、生态环境调节等方面的需要，合理分配水资源"⟩
theorem rule_9547c38a30c2_8 (e : Evidence) :
    review check_9547c38a30c2_8 e = .supports ↔ e.scope check_9547c38a30c2_8.lead = .yes ∧
      e.subject check_9547c38a30c2_8.lead = .yes ∧ frameMatches check_9547c38a30c2_8 e = .yes ∧ e.excepted = .no ∧
      found check_9547c38a30c2_8 e true = true ∧ found check_9547c38a30c2_8 e false = false :=
  support_iff check_9547c38a30c2_8 e
example : tests check_9547c38a30c2_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
