import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第二十五条（节选）　中国（广西）自由贸易试验区南宁片区应当发挥综合政策优势，优化科技政策环境和创新生态，增强创新政策叠加辐射效应，在人才交流培养、科技研发合作、技术转移转化、产业协同创新等方面加快开放合作和体制机制创新，激发各类主体创新能力，为本市科技创新提供先行示范。
明确要求的主语或事项与履行记录
-/
def check_2148dbf131d9_25 : Rule :=
  ⟨"中国（广西）自由贸易试验区南宁片区", .subject, "应当发挥综合政策优势，优化科技政策环境和创新生态，增强创新政策叠加辐射效应，在人才交流培养、科技研发合作、技术转移转化、产业协同创新等方面加快开放合作和体制机制创新，激发各类主体创新能力，为本市科技创新提供先行示范"⟩
theorem rule_2148dbf131d9_25 (e : Evidence) :
    review check_2148dbf131d9_25 e = .supports ↔ e.scope check_2148dbf131d9_25.lead = .yes ∧
      e.subject check_2148dbf131d9_25.lead = .yes ∧ frameMatches check_2148dbf131d9_25 e = .yes ∧ e.excepted = .no ∧
      found check_2148dbf131d9_25 e true = true ∧ found check_2148dbf131d9_25 e false = false :=
  support_iff check_2148dbf131d9_25 e
set_option maxRecDepth 4096 in
example : tests check_2148dbf131d9_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
