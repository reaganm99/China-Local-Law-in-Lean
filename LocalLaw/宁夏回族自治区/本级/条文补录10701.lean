import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第六十二条（节选）　代表在自治区人民代表大会各种会议上发言，应当围绕会议确定的议题，充分发表意见。
主语或事项与履行记录
-/
def check_86c365e18969_62 : Rule :=
  ⟨"代表在自治区人民代表大会各种会议上发言，", .subject, "应当围绕会议确定的议题，充分发表意见"⟩
theorem rule_86c365e18969_62 (e : Evidence) :
    review check_86c365e18969_62 e = .supports ↔ e.scope check_86c365e18969_62.lead = .yes ∧
      e.subject check_86c365e18969_62.lead = .yes ∧ frameMatches check_86c365e18969_62 e = .yes ∧ e.excepted = .no ∧
      found check_86c365e18969_62 e true = true ∧ found check_86c365e18969_62 e false = false :=
  support_iff check_86c365e18969_62 e
example : tests check_86c365e18969_62 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第七十三条（节选）　自治区人民政府对先行区建设工作不力、问题突出的地区，应当约谈所在地县级以上人民政府及其有关部门主要负责人，要求其采取措施及时整改。
主语或事项与履行记录
-/
def check_14ccc0c73646_73 : Rule :=
  ⟨"自治区人民政府对先行区建设工作不力、问题突出的地区，", .subject, "应当约谈所在地县级以上人民政府及其有关部门主要负责人，要求其采取措施及时整改"⟩
theorem rule_14ccc0c73646_73 (e : Evidence) :
    review check_14ccc0c73646_73 e = .supports ↔ e.scope check_14ccc0c73646_73.lead = .yes ∧
      e.subject check_14ccc0c73646_73.lead = .yes ∧ frameMatches check_14ccc0c73646_73 e = .yes ∧ e.excepted = .no ∧
      found check_14ccc0c73646_73 e true = true ∧ found check_14ccc0c73646_73 e false = false :=
  support_iff check_14ccc0c73646_73 e
example : tests check_14ccc0c73646_73 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
