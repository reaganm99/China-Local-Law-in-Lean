import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第四条（节选）　制定地方性法规，应当坚持中国共产党的领导，遵循《中华人民共和国立法法》规定的基本原则，坚持不抵触、有特色、可操作。
主语或事项与履行记录
-/
def check_a4f0c10d137c_4 : Rule :=
  ⟨"制定地方性法规，", .subject, "应当坚持中国共产党的领导，遵循《中华人民共和国立法法》规定的基本原则，坚持不抵触、有特色、可操作"⟩
theorem rule_a4f0c10d137c_4 (e : Evidence) :
    review check_a4f0c10d137c_4 e = .supports ↔ e.scope check_a4f0c10d137c_4.lead = .yes ∧
      e.subject check_a4f0c10d137c_4.lead = .yes ∧ frameMatches check_a4f0c10d137c_4 e = .yes ∧ e.excepted = .no ∧
      found check_a4f0c10d137c_4 e true = true ∧ found check_a4f0c10d137c_4 e false = false :=
  support_iff check_a4f0c10d137c_4 e
example : tests check_a4f0c10d137c_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第三十一条（节选）　广播电台、电视台、报刊出版单位、网络平台、微信公众号等大众传播媒介应当褒扬文明行为，宣传先进典型，发布公益广告，依法曝光不文明行为。
主语或事项与履行记录
-/
def check_d2315485ce1c_31 : Rule :=
  ⟨"广播电台、电视台、报刊出版单位、网络平台、微信公众号等大众传播媒介", .subject, "应当褒扬文明行为，宣传先进典型，发布公益广告，依法曝光不文明行为"⟩
theorem rule_d2315485ce1c_31 (e : Evidence) :
    review check_d2315485ce1c_31 e = .supports ↔ e.scope check_d2315485ce1c_31.lead = .yes ∧
      e.subject check_d2315485ce1c_31.lead = .yes ∧ frameMatches check_d2315485ce1c_31 e = .yes ∧ e.excepted = .no ∧
      found check_d2315485ce1c_31 e true = true ∧ found check_d2315485ce1c_31 e false = false :=
  support_iff check_d2315485ce1c_31 e
example : tests check_d2315485ce1c_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第十六条（节选）　苏仙岭―万华岩风景名胜区管理机构应当按照划定的苏仙岭摩崖石刻群（三绝碑、升仙石石刻、白鹿洞石刻）、万华岩摩崖石刻群、坦山岩劝农记事碑等石刻碑刻以及屈将室、苏仙岭古凉亭群、万华岩古堡、正岩古堡等文物古迹和历史文化建筑的保护范围，设置标志说明，制定保护措施。
主语或事项与履行记录
-/
def check_2e11101802d3_16 : Rule :=
  ⟨"苏仙岭―万华岩风景名胜区管理机构", .subject, "应当按照划定的苏仙岭摩崖石刻群（三绝碑、升仙石石刻、白鹿洞石刻）、万华岩摩崖石刻群、坦山岩劝农记事碑等石刻碑刻以及屈将室、苏仙岭古凉亭群、万华岩古堡、正岩古堡等文物古迹和历史文化建筑的保护范围，设置标志说明，制定保护措施"⟩
theorem rule_2e11101802d3_16 (e : Evidence) :
    review check_2e11101802d3_16 e = .supports ↔ e.scope check_2e11101802d3_16.lead = .yes ∧
      e.subject check_2e11101802d3_16.lead = .yes ∧ frameMatches check_2e11101802d3_16 e = .yes ∧ e.excepted = .no ∧
      found check_2e11101802d3_16 e true = true ∧ found check_2e11101802d3_16 e false = false :=
  support_iff check_2e11101802d3_16 e
set_option maxRecDepth 4096 in
example : tests check_2e11101802d3_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
