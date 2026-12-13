import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文节选
第三条（节选）　怀化国际陆港建设应当坚持改革创新、先行先试，坚持以港兴产、以产兴城、港产城一体化发展，高水平建设中国（湖南）自由贸易试验区协同联动区、商贸服务型国家物流枢纽样板区、对接东盟合作的先行示范区、以东盟为重点的国际货物集结中心，建成全国一流国际陆港。
主语或事项与履行记录
-/
def check_c32f4876f2f3_3 : Rule :=
  ⟨"怀化国际陆港建设", .subject, "应当坚持改革创新、先行先试，坚持以港兴产、以产兴城、港产城一体化发展，高水平建设中国（湖南）自由贸易试验区协同联动区、商贸服务型国家物流枢纽样板区、对接东盟合作的先行示范区、以东盟为重点的国际货物集结中心，建成全国一流国际陆港"⟩
theorem rule_c32f4876f2f3_3 (e : Evidence) :
    review check_c32f4876f2f3_3 e = .supports ↔ e.scope check_c32f4876f2f3_3.lead = .yes ∧
      e.subject check_c32f4876f2f3_3.lead = .yes ∧ frameMatches check_c32f4876f2f3_3 e = .yes ∧ e.excepted = .no ∧
      found check_c32f4876f2f3_3 e true = true ∧ found check_c32f4876f2f3_3 e false = false :=
  support_iff check_c32f4876f2f3_3 e
set_option maxRecDepth 4096 in
example : tests check_c32f4876f2f3_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
