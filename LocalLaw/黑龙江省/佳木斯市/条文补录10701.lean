import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第二十四条（节选）　起草地方性法规草案，应当针对问题深入调查研究，广泛听取意见，科学论证评估，遵循立法技术规范，保证法规草案文本质量。
主语或事项与履行记录
-/
def check_90be3d8a3bbb_24 : Rule :=
  ⟨"起草地方性法规草案，", .subject, "应当针对问题深入调查研究，广泛听取意见，科学论证评估，遵循立法技术规范，保证法规草案文本质量"⟩
theorem rule_90be3d8a3bbb_24 (e : Evidence) :
    review check_90be3d8a3bbb_24 e = .supports ↔ e.scope check_90be3d8a3bbb_24.lead = .yes ∧
      e.subject check_90be3d8a3bbb_24.lead = .yes ∧ frameMatches check_90be3d8a3bbb_24 e = .yes ∧ e.excepted = .no ∧
      found check_90be3d8a3bbb_24 e true = true ∧ found check_90be3d8a3bbb_24 e false = false :=
  support_iff check_90be3d8a3bbb_24 e
example : tests check_90be3d8a3bbb_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第二十三条（节选）　市、县（市、区）精神文明建设指导委员会办事机构应当会同有关部门以及新闻媒体设立不文明行为曝光平台。
主语或事项与履行记录
-/
def check_13543cb89a2a_23 : Rule :=
  ⟨"市、县（市、区）精神文明建设指导委员会办事机构", .subject, "应当会同有关部门以及新闻媒体设立不文明行为曝光平台"⟩
theorem rule_13543cb89a2a_23 (e : Evidence) :
    review check_13543cb89a2a_23 e = .supports ↔ e.scope check_13543cb89a2a_23.lead = .yes ∧
      e.subject check_13543cb89a2a_23.lead = .yes ∧ frameMatches check_13543cb89a2a_23 e = .yes ∧ e.excepted = .no ∧
      found check_13543cb89a2a_23 e true = true ∧ found check_13543cb89a2a_23 e false = false :=
  support_iff check_13543cb89a2a_23 e
example : tests check_13543cb89a2a_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
