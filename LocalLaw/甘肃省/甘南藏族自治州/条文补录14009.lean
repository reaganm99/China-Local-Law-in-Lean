import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第三十八条（节选）　自治州人民政府结合物业管理工作需要，应当制定住宅物业服务规范、住宅物业服务评议规定。
主语或事项与履行记录
-/
def check_594403bd1123_38 : Rule :=
  ⟨"自治州人民政府结合物业管理工作需要，", .subject, "应当制定住宅物业服务规范、住宅物业服务评议规定"⟩
theorem rule_594403bd1123_38 (e : Evidence) :
    review check_594403bd1123_38 e = .supports ↔ e.scope check_594403bd1123_38.lead = .yes ∧
      e.subject check_594403bd1123_38.lead = .yes ∧ frameMatches check_594403bd1123_38 e = .yes ∧ e.excepted = .no ∧
      found check_594403bd1123_38 e true = true ∧ found check_594403bd1123_38 e false = false :=
  support_iff check_594403bd1123_38 e
example : tests check_594403bd1123_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第三条（节选）　洮河流域生态保护应当落实重在保护、要在治理的要求，坚持生态优先、绿色发展，量水而行、节水为重，因地制宜、分类施策，统筹协调、公众参与的原则。
主语或事项与履行记录
-/
def check_276f5d20afaa_3 : Rule :=
  ⟨"洮河流域生态保护", .subject, "应当落实重在保护、要在治理的要求，坚持生态优先、绿色发展，量水而行、节水为重，因地制宜、分类施策，统筹协调、公众参与的原则"⟩
theorem rule_276f5d20afaa_3 (e : Evidence) :
    review check_276f5d20afaa_3 e = .supports ↔ e.scope check_276f5d20afaa_3.lead = .yes ∧
      e.subject check_276f5d20afaa_3.lead = .yes ∧ frameMatches check_276f5d20afaa_3 e = .yes ∧ e.excepted = .no ∧
      found check_276f5d20afaa_3 e true = true ∧ found check_276f5d20afaa_3 e false = false :=
  support_iff check_276f5d20afaa_3 e
example : tests check_276f5d20afaa_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
