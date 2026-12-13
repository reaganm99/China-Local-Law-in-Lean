import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文节选
第十条（节选）　住宅电梯的安装、改造、修理，应当由制造单位或者其委托的依法取得相应许可的单位进行。
主语或事项与履行记录
-/
def check_2f5904455293_10 : Rule :=
  ⟨"住宅电梯的安装、改造、修理，", .subject, "应当由制造单位或者其委托的依法取得相应许可的单位进行"⟩
theorem rule_2f5904455293_10 (e : Evidence) :
    review check_2f5904455293_10 e = .supports ↔ e.scope check_2f5904455293_10.lead = .yes ∧
      e.subject check_2f5904455293_10.lead = .yes ∧ frameMatches check_2f5904455293_10 e = .yes ∧ e.excepted = .no ∧
      found check_2f5904455293_10 e true = true ∧ found check_2f5904455293_10 e false = false :=
  support_iff check_2f5904455293_10 e
example : tests check_2f5904455293_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第十四条（节选）　城市建设和管理，应当注重保护文物古迹等历史文化遗产，注意保护具有典型时代特色的建筑物和构筑物。
主语或事项与履行记录
-/
def check_9ddf1a8e5ec8_14 : Rule :=
  ⟨"城市建设和管理，", .subject, "应当注重保护文物古迹等历史文化遗产，注意保护具有典型时代特色的建筑物和构筑物"⟩
theorem rule_9ddf1a8e5ec8_14 (e : Evidence) :
    review check_9ddf1a8e5ec8_14 e = .supports ↔ e.scope check_9ddf1a8e5ec8_14.lead = .yes ∧
      e.subject check_9ddf1a8e5ec8_14.lead = .yes ∧ frameMatches check_9ddf1a8e5ec8_14 e = .yes ∧ e.excepted = .no ∧
      found check_9ddf1a8e5ec8_14 e true = true ∧ found check_9ddf1a8e5ec8_14 e false = false :=
  support_iff check_9ddf1a8e5ec8_14 e
example : tests check_9ddf1a8e5ec8_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
