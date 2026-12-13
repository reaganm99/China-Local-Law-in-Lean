import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第七条（节选）　单位和个人通过创作、生产、传播、展示等方式提供文化旅游产品和服务，应当遵守法律法规，自觉维护民族团结、文化安全和公序良俗，弘扬和践行社会主义核心价值观。
主语或事项与履行记录
-/
def check_8d5572ddccb9_7 : Rule :=
  ⟨"单位和个人通过创作、生产、传播、展示等方式提供文化旅游产品和服务，", .subject, "应当遵守法律法规，自觉维护民族团结、文化安全和公序良俗，弘扬和践行社会主义核心价值观"⟩
theorem rule_8d5572ddccb9_7 (e : Evidence) :
    review check_8d5572ddccb9_7 e = .supports ↔ e.scope check_8d5572ddccb9_7.lead = .yes ∧
      e.subject check_8d5572ddccb9_7.lead = .yes ∧ frameMatches check_8d5572ddccb9_7 e = .yes ∧ e.excepted = .no ∧
      found check_8d5572ddccb9_7 e true = true ∧ found check_8d5572ddccb9_7 e false = false :=
  support_iff check_8d5572ddccb9_7 e
example : tests check_8d5572ddccb9_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第二十二条（节选）　自治州、县（市）人民政府应当结合乡村振兴战略，挖掘乡村自然资源和特色民俗文化，因地制宜发展乡村旅游。
主语或事项与履行记录
-/
def check_8d5572ddccb9_22 : Rule :=
  ⟨"自治州、县（市）人民政府", .subject, "应当结合乡村振兴战略，挖掘乡村自然资源和特色民俗文化，因地制宜发展乡村旅游"⟩
theorem rule_8d5572ddccb9_22 (e : Evidence) :
    review check_8d5572ddccb9_22 e = .supports ↔ e.scope check_8d5572ddccb9_22.lead = .yes ∧
      e.subject check_8d5572ddccb9_22.lead = .yes ∧ frameMatches check_8d5572ddccb9_22 e = .yes ∧ e.excepted = .no ∧
      found check_8d5572ddccb9_22 e true = true ∧ found check_8d5572ddccb9_22 e false = false :=
  support_iff check_8d5572ddccb9_22 e
example : tests check_8d5572ddccb9_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第二十二条（节选）　燃气价格以及相关服务收费项目和标准的制定、调整，应当遵守法律、法规的有关规定。
主语或事项与履行记录
-/
def check_c0fb7ef6d5ce_22 : Rule :=
  ⟨"燃气价格以及相关服务收费项目和标准的制定、调整，", .subject, "应当遵守法律、法规的有关规定"⟩
theorem rule_c0fb7ef6d5ce_22 (e : Evidence) :
    review check_c0fb7ef6d5ce_22 e = .supports ↔ e.scope check_c0fb7ef6d5ce_22.lead = .yes ∧
      e.subject check_c0fb7ef6d5ce_22.lead = .yes ∧ frameMatches check_c0fb7ef6d5ce_22 e = .yes ∧ e.excepted = .no ∧
      found check_c0fb7ef6d5ce_22 e true = true ∧ found check_c0fb7ef6d5ce_22 e false = false :=
  support_iff check_c0fb7ef6d5ce_22 e
example : tests check_c0fb7ef6d5ce_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第四条（节选）　流域生态环境保护，应当坚持保护优先、预防为主、综合治理、公众参与、损害担责的原则。
主语或事项与履行记录
-/
def check_573fad5025a7_4 : Rule :=
  ⟨"流域生态环境保护，", .subject, "应当坚持保护优先、预防为主、综合治理、公众参与、损害担责的原则"⟩
theorem rule_573fad5025a7_4 (e : Evidence) :
    review check_573fad5025a7_4 e = .supports ↔ e.scope check_573fad5025a7_4.lead = .yes ∧
      e.subject check_573fad5025a7_4.lead = .yes ∧ frameMatches check_573fad5025a7_4 e = .yes ∧ e.excepted = .no ∧
      found check_573fad5025a7_4 e true = true ∧ found check_573fad5025a7_4 e false = false :=
  support_iff check_573fad5025a7_4 e
example : tests check_573fad5025a7_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第十二条（节选）　流域内各级人民政府和兵团第二师各团镇制定的流域生态环境保护规划和资源开发利用规划，应当与新疆生态功能区划相衔接，突出对各类生态功能区的保护。
主语或事项与履行记录
-/
def check_573fad5025a7_12 : Rule :=
  ⟨"流域内各级人民政府和兵团第二师各团镇制定的流域生态环境保护规划和资源开发利用规划，", .subject, "应当与新疆生态功能区划相衔接，突出对各类生态功能区的保护"⟩
theorem rule_573fad5025a7_12 (e : Evidence) :
    review check_573fad5025a7_12 e = .supports ↔ e.scope check_573fad5025a7_12.lead = .yes ∧
      e.subject check_573fad5025a7_12.lead = .yes ∧ frameMatches check_573fad5025a7_12 e = .yes ∧ e.excepted = .no ∧
      found check_573fad5025a7_12 e true = true ∧ found check_573fad5025a7_12 e false = false :=
  support_iff check_573fad5025a7_12 e
example : tests check_573fad5025a7_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
