import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文节选
第十六条（节选）　老城区应当结合城市更新、道路改扩建、河道治理以及地下空间开发，逐步推进海绵城市建设。
主语或事项与履行记录
-/
def check_3391d8373615_16 : Rule :=
  ⟨"老城区", .subject, "应当结合城市更新、道路改扩建、河道治理以及地下空间开发，逐步推进海绵城市建设"⟩
theorem rule_3391d8373615_16 (e : Evidence) :
    review check_3391d8373615_16 e = .supports ↔ e.scope check_3391d8373615_16.lead = .yes ∧
      e.subject check_3391d8373615_16.lead = .yes ∧ frameMatches check_3391d8373615_16 e = .yes ∧ e.excepted = .no ∧
      found check_3391d8373615_16 e true = true ∧ found check_3391d8373615_16 e false = false :=
  support_iff check_3391d8373615_16 e
example : tests check_3391d8373615_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第五十五条（节选）　促进渭河流域高质量发展应当完整、准确、全面贯彻新发展理念，加快绿色低碳发展方式转型，以科技创新引领产业创新，以生态保护为前提，优化调整区域经济和生产力布局，培育和发展新质生产力。
主语或事项与履行记录
-/
def check_0deb042d1e21_55 : Rule :=
  ⟨"促进渭河流域高质量发展", .subject, "应当完整、准确、全面贯彻新发展理念，加快绿色低碳发展方式转型，以科技创新引领产业创新，以生态保护为前提，优化调整区域经济和生产力布局，培育和发展新质生产力"⟩
theorem rule_0deb042d1e21_55 (e : Evidence) :
    review check_0deb042d1e21_55 e = .supports ↔ e.scope check_0deb042d1e21_55.lead = .yes ∧
      e.subject check_0deb042d1e21_55.lead = .yes ∧ frameMatches check_0deb042d1e21_55 e = .yes ∧ e.excepted = .no ∧
      found check_0deb042d1e21_55 e true = true ∧ found check_0deb042d1e21_55 e false = false :=
  support_iff check_0deb042d1e21_55 e
example : tests check_0deb042d1e21_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
