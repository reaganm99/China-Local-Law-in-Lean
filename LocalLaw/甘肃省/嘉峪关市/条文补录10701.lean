import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
原文节选
第十五条（节选）　在家庭生活中，应当养成科学健康、勤俭节约的良好用餐习惯，按照生活实际需要采购、储存和制作食品。
主语或事项与履行记录
-/
def check_67362e82c276_15 : Rule :=
  ⟨"在家庭生活中，", .subject, "应当养成科学健康、勤俭节约的良好用餐习惯，按照生活实际需要采购、储存和制作食品"⟩
theorem rule_67362e82c276_15 (e : Evidence) :
    review check_67362e82c276_15 e = .supports ↔ e.scope check_67362e82c276_15.lead = .yes ∧
      e.subject check_67362e82c276_15.lead = .yes ∧ frameMatches check_67362e82c276_15 e = .yes ∧ e.excepted = .no ∧
      found check_67362e82c276_15 e true = true ∧ found check_67362e82c276_15 e false = false :=
  support_iff check_67362e82c276_15 e
example : tests check_67362e82c276_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
