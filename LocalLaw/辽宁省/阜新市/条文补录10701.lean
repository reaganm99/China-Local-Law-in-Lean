import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第十九条（节选）　在农村地区开展休闲、娱乐等活动产生的生活垃圾，应当分类投放到指定地点或者自行带走。
主语或事项与履行记录
-/
def check_d37c537ce573_19 : Rule :=
  ⟨"在农村地区开展休闲、娱乐等活动产生的生活垃圾，", .subject, "应当分类投放到指定地点或者自行带走"⟩
theorem rule_d37c537ce573_19 (e : Evidence) :
    review check_d37c537ce573_19 e = .supports ↔ e.scope check_d37c537ce573_19.lead = .yes ∧
      e.subject check_d37c537ce573_19.lead = .yes ∧ frameMatches check_d37c537ce573_19 e = .yes ∧ e.excepted = .no ∧
      found check_d37c537ce573_19 e true = true ∧ found check_d37c537ce573_19 e false = false :=
  support_iff check_d37c537ce573_19 e
example : tests check_d37c537ce573_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《阜新市查海文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0
原文节选
第二十条（节选）　阜新查海遗址博物馆应当提升文物展示水平，充分利用博物馆资源，发挥公共文化服务功能。
主语或事项与履行记录
-/
def check_f1358fea9ff0_20 : Rule :=
  ⟨"阜新查海遗址博物馆", .subject, "应当提升文物展示水平，充分利用博物馆资源，发挥公共文化服务功能"⟩
theorem rule_f1358fea9ff0_20 (e : Evidence) :
    review check_f1358fea9ff0_20 e = .supports ↔ e.scope check_f1358fea9ff0_20.lead = .yes ∧
      e.subject check_f1358fea9ff0_20.lead = .yes ∧ frameMatches check_f1358fea9ff0_20 e = .yes ∧ e.excepted = .no ∧
      found check_f1358fea9ff0_20 e true = true ∧ found check_f1358fea9ff0_20 e false = false :=
  support_iff check_f1358fea9ff0_20 e
example : tests check_f1358fea9ff0_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
原文节选
第四条（节选）　辽代城址、塔、墓葬的保护和利用，应当坚持保护第一、加强管理、挖掘价值、有效利用、让文物活起来的新时代文物工作方针。
主语或事项与履行记录
-/
def check_4552e5af0e39_4 : Rule :=
  ⟨"辽代城址、塔、墓葬的保护和利用，", .subject, "应当坚持保护第一、加强管理、挖掘价值、有效利用、让文物活起来的新时代文物工作方针"⟩
theorem rule_4552e5af0e39_4 (e : Evidence) :
    review check_4552e5af0e39_4 e = .supports ↔ e.scope check_4552e5af0e39_4.lead = .yes ∧
      e.subject check_4552e5af0e39_4.lead = .yes ∧ frameMatches check_4552e5af0e39_4 e = .yes ∧ e.excepted = .no ∧
      found check_4552e5af0e39_4 e true = true ∧ found check_4552e5af0e39_4 e false = false :=
  support_iff check_4552e5af0e39_4 e
example : tests check_4552e5af0e39_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
