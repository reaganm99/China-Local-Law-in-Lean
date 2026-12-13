import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第二十七条（节选）　公共场所、公共媒体、公共交通工具广告介质应当宣传文明行为规范，刊播公益广告，传播文明行为先进事迹。
主语或事项与履行记录
-/
def check_5414b83900be_27 : Rule :=
  ⟨"公共场所、公共媒体、公共交通工具广告介质", .subject, "应当宣传文明行为规范，刊播公益广告，传播文明行为先进事迹"⟩
theorem rule_5414b83900be_27 (e : Evidence) :
    review check_5414b83900be_27 e = .supports ↔ e.scope check_5414b83900be_27.lead = .yes ∧
      e.subject check_5414b83900be_27.lead = .yes ∧ frameMatches check_5414b83900be_27 e = .yes ∧ e.excepted = .no ∧
      found check_5414b83900be_27 e true = true ∧ found check_5414b83900be_27 e false = false :=
  support_iff check_5414b83900be_27 e
example : tests check_5414b83900be_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第十条（节选）　市人民政府、船山区人民政府和三园区管委会应当建设、维护观音湖保护范围内的生态湿地和防洪堤坝、截污系统、海事码头等设施。
主语或事项与履行记录
-/
def check_9e0923b58264_10 : Rule :=
  ⟨"市人民政府、船山区人民政府和三园区管委会", .subject, "应当建设、维护观音湖保护范围内的生态湿地和防洪堤坝、截污系统、海事码头等设施"⟩
theorem rule_9e0923b58264_10 (e : Evidence) :
    review check_9e0923b58264_10 e = .supports ↔ e.scope check_9e0923b58264_10.lead = .yes ∧
      e.subject check_9e0923b58264_10.lead = .yes ∧ frameMatches check_9e0923b58264_10 e = .yes ∧ e.excepted = .no ∧
      found check_9e0923b58264_10 e true = true ∧ found check_9e0923b58264_10 e false = false :=
  support_iff check_9e0923b58264_10 e
example : tests check_9e0923b58264_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
