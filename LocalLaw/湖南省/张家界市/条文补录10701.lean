import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第四条（节选）　制定地方性法规，应当坚持中国共产党的领导，遵循《中华人民共和国立法法》规定的基本原则，坚持不抵触、有特色、可操作。
主语或事项与履行记录
-/
def check_97552dd6ac9a_4 : Rule :=
  ⟨"制定地方性法规，", .subject, "应当坚持中国共产党的领导，遵循《中华人民共和国立法法》规定的基本原则，坚持不抵触、有特色、可操作"⟩
theorem rule_97552dd6ac9a_4 (e : Evidence) :
    review check_97552dd6ac9a_4 e = .supports ↔ e.scope check_97552dd6ac9a_4.lead = .yes ∧
      e.subject check_97552dd6ac9a_4.lead = .yes ∧ frameMatches check_97552dd6ac9a_4 e = .yes ∧ e.excepted = .no ∧
      found check_97552dd6ac9a_4 e true = true ∧ found check_97552dd6ac9a_4 e false = false :=
  support_iff check_97552dd6ac9a_4 e
example : tests check_97552dd6ac9a_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第十八条（节选）　建设单位或村（居）民应当严格按照设计方案或选定的建房标准图集，彰显建筑风貌特色，精心组织施工，确保工程质量和安全。
主语或事项与履行记录
-/
def check_bad13381ab3a_18 : Rule :=
  ⟨"建设单位或村（居）民", .subject, "应当严格按照设计方案或选定的建房标准图集，彰显建筑风貌特色，精心组织施工，确保工程质量和安全"⟩
theorem rule_bad13381ab3a_18 (e : Evidence) :
    review check_bad13381ab3a_18 e = .supports ↔ e.scope check_bad13381ab3a_18.lead = .yes ∧
      e.subject check_bad13381ab3a_18.lead = .yes ∧ frameMatches check_bad13381ab3a_18 e = .yes ∧ e.excepted = .no ∧
      found check_bad13381ab3a_18 e true = true ∧ found check_bad13381ab3a_18 e false = false :=
  support_iff check_bad13381ab3a_18 e
example : tests check_bad13381ab3a_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文节选
第二十条（节选）　设置非大型户外广告和招牌，应当按照专项规划、城市容貌标准和户外广告设施技术规范等要求设置。
主语或事项与履行记录
-/
def check_e14654e20914_20 : Rule :=
  ⟨"设置非大型户外广告和招牌，", .subject, "应当按照专项规划、城市容貌标准和户外广告设施技术规范等要求设置"⟩
theorem rule_e14654e20914_20 (e : Evidence) :
    review check_e14654e20914_20 e = .supports ↔ e.scope check_e14654e20914_20.lead = .yes ∧
      e.subject check_e14654e20914_20.lead = .yes ∧ frameMatches check_e14654e20914_20 e = .yes ∧ e.excepted = .no ∧
      found check_e14654e20914_20 e true = true ∧ found check_e14654e20914_20 e false = false :=
  support_iff check_e14654e20914_20 e
example : tests check_e14654e20914_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第三十条（节选）　市、县（区）文明办应当会同有关部门采取多种方式和途径，开展社会主义核心价值观教育和文明旅游、法治教育等相关知识培训，规范法律、政策的宣传用语，提升公民文明道德素养。
主语或事项与履行记录
-/
def check_6ec67b33b8f9_30 : Rule :=
  ⟨"市、县（区）文明办", .subject, "应当会同有关部门采取多种方式和途径，开展社会主义核心价值观教育和文明旅游、法治教育等相关知识培训，规范法律、政策的宣传用语，提升公民文明道德素养"⟩
theorem rule_6ec67b33b8f9_30 (e : Evidence) :
    review check_6ec67b33b8f9_30 e = .supports ↔ e.scope check_6ec67b33b8f9_30.lead = .yes ∧
      e.subject check_6ec67b33b8f9_30.lead = .yes ∧ frameMatches check_6ec67b33b8f9_30 e = .yes ∧ e.excepted = .no ∧
      found check_6ec67b33b8f9_30 e true = true ∧ found check_6ec67b33b8f9_30 e false = false :=
  support_iff check_6ec67b33b8f9_30 e
example : tests check_6ec67b33b8f9_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第四十四条（节选）　广播电台、电视台、报刊出版单位、网络平台等大众传播媒介应当积极传播文明行为，宣传文明旅游公益广告，加强对不文明行为的舆论监督，曝光、批评、谴责不文明行为。
主语或事项与履行记录
-/
def check_6ec67b33b8f9_44 : Rule :=
  ⟨"广播电台、电视台、报刊出版单位、网络平台等大众传播媒介", .subject, "应当积极传播文明行为，宣传文明旅游公益广告，加强对不文明行为的舆论监督，曝光、批评、谴责不文明行为"⟩
theorem rule_6ec67b33b8f9_44 (e : Evidence) :
    review check_6ec67b33b8f9_44 e = .supports ↔ e.scope check_6ec67b33b8f9_44.lead = .yes ∧
      e.subject check_6ec67b33b8f9_44.lead = .yes ∧ frameMatches check_6ec67b33b8f9_44 e = .yes ∧ e.excepted = .no ∧
      found check_6ec67b33b8f9_44 e true = true ∧ found check_6ec67b33b8f9_44 e false = false :=
  support_iff check_6ec67b33b8f9_44 e
example : tests check_6ec67b33b8f9_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第六条（节选）　每年四月为爱国卫生活动月，爱卫会应当集中宣传和普及爱国卫生知识，开展爱国卫生活动。
主语或事项与履行记录
-/
def check_ee65727510aa_6 : Rule :=
  ⟨"每年四月为爱国卫生活动月，爱卫会", .subject, "应当集中宣传和普及爱国卫生知识，开展爱国卫生活动"⟩
theorem rule_ee65727510aa_6 (e : Evidence) :
    review check_ee65727510aa_6 e = .supports ↔ e.scope check_ee65727510aa_6.lead = .yes ∧
      e.subject check_ee65727510aa_6.lead = .yes ∧ frameMatches check_ee65727510aa_6 e = .yes ∧ e.excepted = .no ∧
      found check_ee65727510aa_6 e true = true ∧ found check_ee65727510aa_6 e false = false :=
  support_iff check_ee65727510aa_6 e
example : tests check_ee65727510aa_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
