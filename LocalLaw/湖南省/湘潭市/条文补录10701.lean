import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第三条（节选）　制定地方性法规应当坚持中国共产党的领导，遵循《中华人民共和国立法法》规定的基本原则，在不同宪法、法律、行政法规和湖南省本级地方性法规相抵触的前提下，从本市具体情况和实际需要出发，体现人民意志，突出地方特色，保障人民通过多种途径参与立法活动。
主语或事项与履行记录
-/
def check_465b776b4f52_3 : Rule :=
  ⟨"制定地方性法规", .subject, "应当坚持中国共产党的领导，遵循《中华人民共和国立法法》规定的基本原则，在不同宪法、法律、行政法规和湖南省本级地方性法规相抵触的前提下，从本市具体情况和实际需要出发，体现人民意志，突出地方特色，保障人民通过多种途径参与立法活动"⟩
theorem rule_465b776b4f52_3 (e : Evidence) :
    review check_465b776b4f52_3 e = .supports ↔ e.scope check_465b776b4f52_3.lead = .yes ∧
      e.subject check_465b776b4f52_3.lead = .yes ∧ frameMatches check_465b776b4f52_3 e = .yes ∧ e.excepted = .no ∧
      found check_465b776b4f52_3 e true = true ∧ found check_465b776b4f52_3 e false = false :=
  support_iff check_465b776b4f52_3 e
set_option maxRecDepth 4096 in
example : tests check_465b776b4f52_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第二十二条（节选）　每周五为本市文明共建日，全市应当集中宣传新时代文明创建知识，组织开展文明共建活动。
主语或事项与履行记录
-/
def check_d06fbeb054ee_22 : Rule :=
  ⟨"每周五为本市文明共建日，全市", .subject, "应当集中宣传新时代文明创建知识，组织开展文明共建活动"⟩
theorem rule_d06fbeb054ee_22 (e : Evidence) :
    review check_d06fbeb054ee_22 e = .supports ↔ e.scope check_d06fbeb054ee_22.lead = .yes ∧
      e.subject check_d06fbeb054ee_22.lead = .yes ∧ frameMatches check_d06fbeb054ee_22 e = .yes ∧ e.excepted = .no ∧
      found check_d06fbeb054ee_22 e true = true ∧ found check_d06fbeb054ee_22 e false = false :=
  support_iff check_d06fbeb054ee_22 e
example : tests check_d06fbeb054ee_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文节选
第九条（节选）　村庄规划应当坚持节约集约用地和多规合一，注重保护耕地，改善人居环境，彰显历史文化，体现地方特色，合理确定分类布局和规模，满足村民生产生活需求。
主语或事项与履行记录
-/
def check_ff5879871bbb_9 : Rule :=
  ⟨"村庄规划", .subject, "应当坚持节约集约用地和多规合一，注重保护耕地，改善人居环境，彰显历史文化，体现地方特色，合理确定分类布局和规模，满足村民生产生活需求"⟩
theorem rule_ff5879871bbb_9 (e : Evidence) :
    review check_ff5879871bbb_9 e = .supports ↔ e.scope check_ff5879871bbb_9.lead = .yes ∧
      e.subject check_ff5879871bbb_9.lead = .yes ∧ frameMatches check_ff5879871bbb_9 e = .yes ∧ e.excepted = .no ∧
      found check_ff5879871bbb_9 e true = true ∧ found check_ff5879871bbb_9 e false = false :=
  support_iff check_ff5879871bbb_9 e
example : tests check_ff5879871bbb_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第七条（节选）　每年四月是本市爱国卫生月，每月最后一日是本市爱国卫生日，全市应当集中宣传爱国卫生知识，组织开展爱国卫生活动。
主语或事项与履行记录
-/
def check_5665a8b31a23_7 : Rule :=
  ⟨"每年四月是本市爱国卫生月，每月最后一日是本市爱国卫生日，全市", .subject, "应当集中宣传爱国卫生知识，组织开展爱国卫生活动"⟩
theorem rule_5665a8b31a23_7 (e : Evidence) :
    review check_5665a8b31a23_7 e = .supports ↔ e.scope check_5665a8b31a23_7.lead = .yes ∧
      e.subject check_5665a8b31a23_7.lead = .yes ∧ frameMatches check_5665a8b31a23_7 e = .yes ∧ e.excepted = .no ∧
      found check_5665a8b31a23_7 e true = true ∧ found check_5665a8b31a23_7 e false = false :=
  support_iff check_5665a8b31a23_7 e
example : tests check_5665a8b31a23_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
