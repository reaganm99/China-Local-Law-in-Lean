import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第十八条（节选）　附设在城市道路的各类管线、检查井以及其他附属设施，应当符合城市道路养护规范。
主语或事项与履行记录
-/
def check_a8236ae3b22d_18 : Rule :=
  ⟨"附设在城市道路的各类管线、检查井以及其他附属设施，", .subject, "应当符合城市道路养护规范"⟩
theorem rule_a8236ae3b22d_18 (e : Evidence) :
    review check_a8236ae3b22d_18 e = .supports ↔ e.scope check_a8236ae3b22d_18.lead = .yes ∧
      e.subject check_a8236ae3b22d_18.lead = .yes ∧ frameMatches check_a8236ae3b22d_18 e = .yes ∧ e.excepted = .no ∧
      found check_a8236ae3b22d_18 e true = true ∧ found check_a8236ae3b22d_18 e false = false :=
  support_iff check_a8236ae3b22d_18 e
example : tests check_a8236ae3b22d_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
