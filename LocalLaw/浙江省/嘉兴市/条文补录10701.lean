import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第十二条（节选）　市、县（市、区）人民政府及其有关部门、单位应当在财政、税收、保险、教育、住房、就业等方面落实生育支持政策，强化生育保险、生育休假、育儿补贴、生殖健康服务等保障措施，加强社会宣传倡导，营造生育友好社会氛围。
主语或事项与履行记录
-/
def check_7c267787f2b9_12 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门、单位", .subject, "应当在财政、税收、保险、教育、住房、就业等方面落实生育支持政策，强化生育保险、生育休假、育儿补贴、生殖健康服务等保障措施，加强社会宣传倡导，营造生育友好社会氛围"⟩
theorem rule_7c267787f2b9_12 (e : Evidence) :
    review check_7c267787f2b9_12 e = .supports ↔ e.scope check_7c267787f2b9_12.lead = .yes ∧
      e.subject check_7c267787f2b9_12.lead = .yes ∧ frameMatches check_7c267787f2b9_12 e = .yes ∧ e.excepted = .no ∧
      found check_7c267787f2b9_12 e true = true ∧ found check_7c267787f2b9_12 e false = false :=
  support_iff check_7c267787f2b9_12 e
example : tests check_7c267787f2b9_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第十条（节选）　起草地方性法规草案，应当深入调查研究，广泛听取意见，科学论证评估，符合立法技术规范，提高地方性法规草案质量。
主语或事项与履行记录
-/
def check_75f964af02f9_10 : Rule :=
  ⟨"起草地方性法规草案，", .subject, "应当深入调查研究，广泛听取意见，科学论证评估，符合立法技术规范，提高地方性法规草案质量"⟩
theorem rule_75f964af02f9_10 (e : Evidence) :
    review check_75f964af02f9_10 e = .supports ↔ e.scope check_75f964af02f9_10.lead = .yes ∧
      e.subject check_75f964af02f9_10.lead = .yes ∧ frameMatches check_75f964af02f9_10 e = .yes ∧ e.excepted = .no ∧
      found check_75f964af02f9_10 e true = true ∧ found check_75f964af02f9_10 e false = false :=
  support_iff check_75f964af02f9_10 e
example : tests check_75f964af02f9_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第四十七条（节选）　地方性法规公布后，其文本及草案的说明、审议结果报告等，应当在嘉兴市人民代表大会常务委员会公报和中国人大网、中国嘉兴网、嘉兴人大网以及《嘉兴日报》上全文刊载。
主语或事项与履行记录
-/
def check_75f964af02f9_47 : Rule :=
  ⟨"地方性法规公布后，其文本及草案的说明、审议结果报告等，", .subject, "应当在嘉兴市人民代表大会常务委员会公报和中国人大网、中国嘉兴网、嘉兴人大网以及《嘉兴日报》上全文刊载"⟩
theorem rule_75f964af02f9_47 (e : Evidence) :
    review check_75f964af02f9_47 e = .supports ↔ e.scope check_75f964af02f9_47.lead = .yes ∧
      e.subject check_75f964af02f9_47.lead = .yes ∧ frameMatches check_75f964af02f9_47 e = .yes ∧ e.excepted = .no ∧
      found check_75f964af02f9_47 e true = true ∧ found check_75f964af02f9_47 e false = false :=
  support_iff check_75f964af02f9_47 e
example : tests check_75f964af02f9_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文节选
第十三条（节选）　对已确定的文物保护单位（点）、历史建筑、非物质文化遗产和工业遗产，应当依照有关法律、法规和南湖保护规划进行管理和利用。
主语或事项与履行记录
-/
def check_44e3c0022ed4_13 : Rule :=
  ⟨"对已确定的文物保护单位（点）、历史建筑、非物质文化遗产和工业遗产，", .subject, "应当依照有关法律、法规和南湖保护规划进行管理和利用"⟩
theorem rule_44e3c0022ed4_13 (e : Evidence) :
    review check_44e3c0022ed4_13 e = .supports ↔ e.scope check_44e3c0022ed4_13.lead = .yes ∧
      e.subject check_44e3c0022ed4_13.lead = .yes ∧ frameMatches check_44e3c0022ed4_13 e = .yes ∧ e.excepted = .no ∧
      found check_44e3c0022ed4_13 e true = true ∧ found check_44e3c0022ed4_13 e false = false :=
  support_iff check_44e3c0022ed4_13 e
example : tests check_44e3c0022ed4_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
