import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第二十八条（节选）　机场、车站、商场、医疗机构、景区景点等人员密集的单位或者场所，应当按照相关标准配备母婴室、第三卫生间等设施，放置急救设备。
明确要求的主语或事项与履行记录
-/
def check_75bcef496782_28 : Rule :=
  ⟨"机场、车站、商场、医疗机构、景区景点等人员密集的单位或者场所，", .subject, "应当按照相关标准配备母婴室、第三卫生间等设施，放置急救设备"⟩
theorem rule_75bcef496782_28 (e : Evidence) :
    review check_75bcef496782_28 e = .supports ↔ e.scope check_75bcef496782_28.lead = .yes ∧
      e.subject check_75bcef496782_28.lead = .yes ∧ frameMatches check_75bcef496782_28 e = .yes ∧ e.excepted = .no ∧
      found check_75bcef496782_28 e true = true ∧ found check_75bcef496782_28 e false = false :=
  support_iff check_75bcef496782_28 e
example : tests check_75bcef496782_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
